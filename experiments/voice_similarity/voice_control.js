/* Max のメッセージ処理。分析は別プロセス、発音のタイミングは Max 内で管理する。 */
inlets = 1;
outlets = 1;

var onlineReady = false;
var processing = false;
var recording = false;
var dspOn = false;
var playback = 0;
var periodMs = 65;
var durationMs = 130;
var queryGain = 0.7;
var corpusGain = 0.7;
var mix = 0.5;
var rankFrom = 1;
var rankTo = 5;
var spanMs = 200;
var stepMs = 100;
var nextPosition = 0;
var queryStart = 0;
var queryX = 0;
var queryY = 0;
var queryLength = 0;
var qAsset = { path: '', ready: false };
var cAsset = { path: '', ready: false };
var ranks = [];
var incoming = [];
var activeGrains = [];
var queryUntil = 0;
var previewDeck = '';
var previewEnd = 0;
var positionPending = false;
var marking = false;
var captureStarted = false;
var tickTask = new Task(tick, this);
var markTask = new Task(markPlaying, this);
var positionTask = new Task(sendPosition, this);
var geometryTask = new Task(sendGeometry, this);
var recordTask = new Task(recordStop, this);
var closeTask = new Task(recordAnalyse, this);

function send() {
    outlet(0, arrayfromargs(arguments));
}

function status(message) {
    send('statusfield', 'set', message);
}

function online() {
    if (onlineReady) return;
    onlineReady = true;
    status('Query と Corpus を読み込んでください');
    gains();
}

function begin() {
    if (!onlineReady || processing || recording) return false;
    processing = true;
    stopPreview();
    status('処理中…');
    return true;
}

function operationdone() {
    processing = false;
    if (recording) recording = false;
}

function queryfile() {
    if (begin()) send('node', 'query', arrayfromargs(arguments).join(' '));
}

function corpusfolder() {
    if (begin()) send('node', 'corpus', arrayfromargs(arguments).join(' '));
}

function reanalyse() {
    if (begin()) send('node', 'reanalyse');
}

function rerank() {
    send('node', 'rerank');
}

function queryasset(file, name, length, f) {
    queryLength = length;
    nextPosition = f;
    send('positionui', 'set', Math.round(f * 1000));
    send('queryfield', 'set', name + '  /  ' + (length / 1000).toFixed(2) + ' 秒');
    loadAsset(qAsset, 'qmubu', 'qdry', file);
}

function corpusasset(file) {
    loadAsset(cAsset, 'cmubu', 'cdry', file === '-' ? '' : file);
}

function loadAsset(asset, mubu, dry, file) {
    asset.path = file;
    asset.ready = false;
    send(dry, 0);
    send(dry, 'fclose');
    send(mubu, 'clearall');
    if (!file) return;
    send(dry, 'open', file);
    send(mubu, 'read', file, '@name', 'audio', '@resample', 0);
}

function mubuReply(asset, label, args) {
    if (args[0] === 'read' && asset.path) asset.ready = true;
    if (args[0] === 'fileerror') {
        asset.ready = false;
        status(label + ' の MuBu 読み込みに失敗しました');
    }
}

function qreply() { mubuReply(qAsset, 'Query', arrayfromargs(arguments)); }
function creply() { mubuReply(cAsset, 'Corpus', arrayfromargs(arguments)); }

function counts(files, fragments) {
    send('countfield', 'set', files + ' ファイル  /  ' + fragments + ' 断片');
}

function position(n) {
    nextPosition = n / 1000;
    var end = Math.max(0, Math.floor(queryLength - spanMs));
    send('view', 'playhead', queryLength ? nextPosition * end / queryLength : 0);
    // ドラッグ中も数十ミリ秒ごとに照合する。
    if (!positionPending) {
        positionPending = true;
        positionTask.schedule(40);
    }
}

function sendPosition() {
    positionPending = false;
    if (onlineReady) send('node', 'position', nextPosition);
}

function span(n) { spanMs = n; queueGeometry(); }
function step(n) { stepMs = n; queueGeometry(); }

function queueGeometry() {
    geometryTask.cancel();
    geometryTask.schedule(220);
}

function sendGeometry() {
    if (!onlineReady) return;
    if (processing || recording) {
        geometryTask.schedule(220);
        return;
    }
    if (begin()) send('node', 'geometry', spanMs, stepMs);
}

function cursor(f, start, x, y) {
    queryStart = start;
    queryX = x;
    queryY = y;
    send('wherefield', 'set', start + ' ms');
    send('view', 'cursor', queryLength ? start / queryLength : 0, x, y);
}

function resultstart() {
    incoming = [];
    send('view', 'resultstart');
}

function candidate(id, local, absolute, remaining, score, x, y, name) {
    incoming.push({ id: id, absolute: absolute, remaining: remaining, x: x, y: y });
    send('view', 'candidate', id, local, score, x, y, name);
}

function resultend() {
    ranks = incoming;
    send('view', 'resultend');
}

function mode(n) { if (onlineReady) send('node', 'mode', n); }
function count(n) { if (onlineReady) send('node', 'count', n); }
function diverse(n) { if (onlineReady) send('node', 'diverse', n); }
function weight(index, n) { if (onlineReady) send('node', 'weight', index, n); }
function period(n) { periodMs = n; gains(); }
function duration(n) { durationMs = n; gains(); }
function qgain(n) { queryGain = n; gains(); }
function cgain(n) { corpusGain = n; gains(); }
function rankfrom(n) { rankFrom = n; }
function rankto(n) { rankTo = n; }
function blend(n) { mix = n / 1000; gains(); }

function gains() {
    var headroom = 0.75 / (1 + Math.ceil(durationMs / periodMs));
    var q = playback === 1 ? 1 : playback === 3 ? 1 - mix : 0;
    var c = playback === 2 ? 1 : playback === 3 ? mix : 0;
    send('qlevel', q * queryGain * headroom, 15);
    send('clevel', c * corpusGain * headroom, 15);
}

function audio(n) {
    dspOn = n !== 0;
    if (!dspOn) {
        stopPlayback();
        if (captureStarted) {
            recordTask.cancel();
            recordStop();
        }
    }
}

function setplay(n) {
    if (n === 0) { stopPlayback(); return; }
    if (!dspOn || processing || recording) {
        status('DSP をオンにし、素材の準備が終わってから再生してください');
        return;
    }
    if ((n !== 2 && !qAsset.ready) || (n !== 1 && (!cAsset.ready || !ranks.length))) {
        status('再生に必要な素材と候補が揃ってから再生してください');
        return;
    }
    stopPreview();
    tickTask.cancel();
    playback = n;
    send('playfield', 'set', ['停止', 'Query グレイン', 'Corpus グレイン', '混合グレイン'][n]);
    gains();
    tick();
}

function grain(destination, start, length) {
    if (length < 1) return;
    send(destination, 'duration', length);
    send(destination, 'position', start);
    send(destination, 'bang');
}

function tick() {
    if (!playback) return;
    var now = Date.now();
    if (!processing && !recording) {
        if (qAsset.ready && (playback === 1 || playback === 3 && mix < 1) && queryGain > 0) {
            var length = Math.min(durationMs, queryLength - queryStart);
            grain('qgrain', queryStart, length);
            queryUntil = now + length;
            activeGrains.push({ id: -1, x: queryX, y: queryY, end: queryUntil });
        }
        if (cAsset.ready && ranks.length && (playback === 2 || playback === 3 && mix > 0) && corpusGain > 0) {
            var lower = Math.min(rankFrom - 1, ranks.length - 1);
            var upper = Math.min(Math.max(rankFrom, rankTo), ranks.length);
            var item = ranks[lower + Math.floor(Math.random() * (upper - lower))];
            var grainMs = Math.min(durationMs, item.remaining);
            grain('cgrain', item.absolute, grainMs);
            activeGrains.push({ id: item.id, x: item.x, y: item.y, end: now + grainMs });
        }
    }
    if (!marking) markPlaying();
    tickTask.schedule(periodMs);
}

function markPlaying() {
    var now = Date.now();
    activeGrains = activeGrains.filter(function (item) { return item.end > now; });
    var message = ['view', 'active', queryUntil > now ? 1 : 0];
    activeGrains.forEach(function (item) { message.push(item.id, item.x, item.y); });
    send.apply(null, message);
    marking = queryUntil > now || activeGrains.length > 0;
    if (marking) markTask.schedule(30);
}

function stopPlayback() {
    playback = 0;
    tickTask.cancel();
    markTask.cancel();
    marking = false;
    activeGrains = [];
    queryUntil = 0;
    send('view', 'active', 0);
    gains();
    stopPreview();
    send('playfield', 'set', '停止');
}

function stopPreview() {
    var previous = previewDeck;
    previewDeck = '';
    send('view', 'previewmark', -1);
    if (previous) send(previous, 0);
}

function original() {
    if (!dspOn || !qAsset.path || processing || recording) return;
    stopPlayback();
    previewDeck = 'qdry';
    previewEnd = Date.now() + queryLength;
    send('qdry', 1);
    send('playfield', 'set', 'Query 元音声');
}

function preview(id) {
    if (dspOn && cAsset.path && !processing && !recording) send('node', 'preview', id);
}

function fragmentplay(id, start, end) {
    if (!dspOn || processing || recording) return;
    stopPlayback();
    previewDeck = 'cdry';
    previewEnd = Date.now() + end - start;
    send('view', 'previewmark', id);
    send('cdry', 'seek', start, end);
    send('playfield', 'set', 'Corpus 断片');
}

function previewFinished(deck) {
    if (previewDeck !== deck || Date.now() < previewEnd - 80) return;
    previewDeck = '';
    send('view', 'previewmark', -1);
    send('playfield', 'set', '停止');
}

function qdryend() { previewFinished('qdry'); }
function cdryend() { previewFinished('cdry'); }

function capture(seconds) {
    if (!dspOn) { status('録音するには DSP をオンにしてください'); return; }
    if (!begin()) return;
    stopPlayback();
    recording = true;
    send('node', 'record', seconds * 1000);
}

function recordpath(file, length) {
    if (!recording) return;
    if (!dspOn) { recordAnalyse(); return; }
    send('recorder', 'open', file);
    send('recorder', 'record', length);
    captureStarted = true;
    status('録音中  ' + (length / 1000).toFixed(1) + ' 秒');
    recordTask.schedule(length + 100);
}

function recordStop() {
    captureStarted = false;
    send('recorder', 0);
    status('録音を分析中…');
    closeTask.schedule(180);
}

function recordAnalyse() { send('node', 'recorded'); }
function recordfailed() { recording = false; processing = false; }

function anything() {
    // 描画データは信号系に入れず、そのまま jsui に渡す。
    var selectors = ['plotreset', 'points', 'plotdone', 'waveclear', 'wavepart', 'wavedone'];
    if (selectors.indexOf(messagename) < 0) return;
    if (messagename === 'plotreset') {
        activeGrains = [];
        send('view', 'active', 0);
    }
    send.apply(null, ['view', messagename].concat(arrayfromargs(arguments)));
}

function notifydeleted() {
    [tickTask, markTask, positionTask, geometryTask, recordTask, closeTask].forEach(function (task) { task.cancel(); });
}
