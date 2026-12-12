/* MuBu の読込確認、候補表の交換、再生時の候補参照。発音とミックスは Max 側。 */
inlets = 1;
outlets = 6; // Node、MuBu、手ID付き候補、再生可能、状態表示、散布図

var enabled = false;
var onlineReady = false;
var take = 0;
var takeStart = Date.now();
var incomingManifest, loading, pendingManifest;
var bank = { id: '', files: {} };
var incomingTable, table;
var incomingQueryPlot, queryPlot;
var ready = false;
var controls = {};
var restoringSettings = false;
var hands = {};
var sentRows = {};
var grainRequests = {};
var readTimeout = new Task(readFailed, this);

function status(value) { outlet(4, 'set', value); }
function analysis_status() { status(arrayfromargs(arguments).join(' ')); }

function plot_begin(id) { outlet(5, 'plot_begin', id); }
function plot_points() { outlet(5, ['plot_points'].concat(arrayfromargs(arguments))); }
function plot_end(id) { outlet(5, 'plot_end', id); }

function setReady() {
    var next = !!(enabled && !loading && table && table.take === take &&
        table.bank === bank.id && table.rows.some(function (row) {
            return row.items.some(function (item) { return !!bank.files[item.file]; });
        }));
    if (next === ready) return false;
    ready = next;
    outlet(3, ready ? 1 : 0);
    refreshHands();
    return true;
}

function enable(n) {
    enabled = n === 1;
    if (onlineReady && !restoringSettings) outlet(0, 'enable', enabled ? 1 : 0);
    setReady();
    if (!enabled) status('類似検索・過去音声 オフ');
}

function online() {
    if (onlineReady) {
        table = incomingTable = null;
        grainRequests = {};
        setReady();
    }
    onlineReady = true;
    outlet(0, 'reset_take', take, 't_' + takeStart);
    if (!restoringSettings) sendSettings();
    messnamed('m1_similarity_resend_query', 'query_resend', take);
}

function reset_take(id) {
    take = id;
    takeStart = Date.now();
    table = incomingTable = null;
    queryPlot = incomingQueryPlot = null;
    setReady();
    clearLivePlot();
    if (onlineReady) outlet(0, 'reset_take', id, 't_' + takeStart);
}

function manifest_begin(id) { incomingManifest = { id: id, entries: [], files: {}, next: 0 }; }

function manifest_file(id, file, path, length) {
    if (incomingManifest && incomingManifest.id === id) {
        incomingManifest.entries.push({ file: file, path: path, length: length });
    }
}

function manifest_end(id) {
    if (!incomingManifest || incomingManifest.id !== id) return;
    var manifest = incomingManifest;
    incomingManifest = null;
    if (loading) { pendingManifest = manifest; return; }
    load(manifest);
}

function load(manifest) {
    if (bank.id === manifest.id) return;
    loading = manifest;
    bank = { id: '', files: {} };
    setReady();
    outlet(1, 'clearall');
    loadNext();
}

function loadNext() {
    if (!loading) return;
    if (loading.next === loading.entries.length) {
        bank = { id: loading.id, files: loading.files };
        var count = Object.keys(bank.files).length;
        status('MuBu  ' + count + ' / ' + loading.entries.length + ' 本');
        loading = null;
        if (pendingManifest) {
            var pending = pendingManifest;
            pendingManifest = null;
            load(pending);
        }
        setReady();
        return;
    }
    var item = loading.entries[loading.next];
    readTimeout.schedule(15000);
    outlet(1, 'readappend', item.path, '@name', 'audio', '@numchannels', 1, '@resample', 0);
}

function normalize(path) {
    var result = String(path).replace(/\\/g, '/');
    return /^[A-Za-z]:\//.test(result) ? result.toLowerCase() : result;
}

function mubu_reply(kind, index, track, file) {
    if (!loading) return;
    var item = loading.entries[loading.next];
    if ((kind === 'readappend' || kind === 'read') && index >= 1 &&
        normalize(file) === normalize(item.path)) {
        readTimeout.cancel();
        loading.files[item.file] = { index: index, length: item.length };
        loading.next++;
        loadNext();
    } else if (kind === 'fileerror' && normalize(file) === normalize(item.path)) {
        readFailed();
    }
}

function readFailed() {
    if (!loading) return;
    readTimeout.cancel();
    post('[archive similarity] MuBu 読込不可 ' + loading.entries[loading.next].path + '\n');
    loading.next++;
    loadNext();
}

function table_begin(id, revision, bankId, count) {
    if (id !== take) return;
    incomingTable = { take: id, revision: revision, bank: bankId, count: count, rows: [] };
}

function table_rows(revision) {
    if (!incomingTable || incomingTable.revision !== revision) return;
    var data = arrayfromargs(arguments);
    for (var i = 1; i + 1 < data.length;) {
        var row = { start: data[i++], items: [] };
        var count = data[i++];
        if (i + count * 5 > data.length) return;
        for (var j = 0; j < count; j++) {
            row.items.push({ file: data[i++], start: data[i++], score: data[i++], x: data[i++], y: data[i++] });
        }
        incomingTable.rows.push(row);
    }
}

function table_end(id, revision, bankId, elapsed) {
    if (!incomingTable || id !== take || revision !== incomingTable.revision ||
        bankId !== incomingTable.bank || incomingTable.rows.length !== incomingTable.count) return;
    table = incomingTable;
    incomingTable = null;
    if (!setReady()) refreshHands();
    post('[archive similarity] 候補表 ' + table.rows.length + ' 行 / Node 内処理 ' + elapsed + ' ms\n');
}

function query_plot_begin(id, key) {
    if (id === take) incomingQueryPlot = { key: key, rows: [] };
}

function query_plot_points(key) {
    if (!incomingQueryPlot || incomingQueryPlot.key !== key) return;
    var data = arrayfromargs(arguments);
    for (var i = 1; i + 2 < data.length; i += 3) {
        incomingQueryPlot.rows.push({ start: data[i], x: data[i + 1], y: data[i + 2] });
    }
}

function query_plot_end(id, key) {
    if (id !== take || !incomingQueryPlot || incomingQueryPlot.key !== key || !incomingQueryPlot.rows.length) return;
    queryPlot = incomingQueryPlot;
    incomingQueryPlot = null;
    refreshHands();
}

function closestRow(rows, position) {
    var low = 0, high = rows.length - 1;
    while (low < high) {
        var mid = Math.floor((low + high) / 2);
        if (position > (rows[mid].start + rows[mid + 1].start) / 2) low = mid + 1;
        else high = mid;
    }
    return rows[low];
}

function clearLivePlot() {
    sentRows = {};
    grainRequests = {};
    outlet(5, 'clear_live');
}

function monitor(hand, position, playing, azimuthValid, experience) {
    hands[hand] = { position: position, playing: !!(playing && azimuthValid && experience) };
    displayHand(hand);
}

function refreshHands() {
    sentRows = {};
    Object.keys(hands).forEach(displayHand);
}

function displayHand(hand) {
    hand = Number(hand);
    var pose = hands[hand];
    var row = queryPlot && pose.playing ? closestRow(queryPlot.rows, pose.position) : null;
    var candidates = row && ready ? closestRow(table.rows, pose.position) : null;
    var sent = sentRows[hand];
    if (sent && sent.row === row && sent.candidates === candidates) return;
    sentRows[hand] = { row: row, candidates: candidates };
    if (!row) { outlet(5, 'hide_hand', hand); return; }
    var message = ['hand_points', hand, row.x, row.y];
    if (candidates) {
        candidates.items.forEach(function (item) {
            if (bank.files[item.file]) message.push(item.x, item.y);
        });
    }
    outlet(5, message);
}

function query_grain(position, duration) {
    if (!queryPlot || !isFinite(position) || !isFinite(duration) || duration <= 0) return;
    var row = closestRow(queryPlot.rows, position);
    outlet(5, 'sounding', 'query', row.x, row.y, duration);
}

function past_grain(hand, position, duration) {
    var requests = grainRequests[hand];
    if (!ready || !requests || duration <= 0) return;
    var now = Date.now();
    for (var i = 0; i < requests.length; i++) {
        var request = requests[i];
        if (request.until < now) continue;
        var item = request.item;
        if (Math.abs(item.start - position) > 1) continue;
        requests.splice(i, 1);
        outlet(5, 'sounding', 'archive', item.x, item.y, duration);
        return;
    }
}

function pick(hand, position, first, last) {
    if (!ready) return;
    var items = closestRow(table.rows, position).items;
    var stop = Math.min(items.length, Math.max(first, last));
    var usable = [];
    for (var i = Math.max(0, first - 1); i < stop; i++) {
        if (bank.files[items[i].file]) usable.push(items[i]);
    }
    if (!usable.length) return;
    var item = usable[Math.floor(Math.random() * usable.length)];
    var file = bank.files[item.file];
    // MuBu の実際の発音通知に対応する候補を手ごとに保持する。
    var now = Date.now();
    var requests = (grainRequests[hand] || []).filter(function (request) { return request.until > now; });
    if (requests.length >= 256) requests.shift();
    requests.push({ item: item, until: now + 1000 });
    grainRequests[hand] = requests;
    outlet(2, hand, file.index, item.start, Math.max(0, file.length - item.start));
}

function anything() {
    var parameters = ['mode', 'span', 'step', 'count', 'weight'];
    var transient = ['query_begin', 'query_chunk', 'query_end', 'recalculate'];
    var message = [messagename].concat(arrayfromargs(arguments));
    if (parameters.indexOf(messagename) !== -1) {
        controls[messagename === 'weight' ? messagename + message[1] : messagename] = message;
    } else if (transient.indexOf(messagename) === -1) return;
    if (onlineReady && (!restoringSettings || parameters.indexOf(messagename) === -1)) outlet(0, message);
}

function settings_begin() { restoringSettings = true; }

function settings_end() {
    restoringSettings = false;
    if (onlineReady) sendSettings();
}

function sendSettings() {
    var names = ['mode', 'span', 'step', 'count', 'weight0', 'weight1', 'weight2',
        'weight3', 'weight4', 'weight5', 'weight6'];
    if (names.every(function (key) { return controls[key]; })) {
        var values = names.map(function (key) {
            var message = controls[key];
            return message[message.length - 1];
        });
        outlet(0, ['settings_batch', enabled ? 1 : 0].concat(values));
    } else {
        Object.keys(controls).forEach(function (key) { outlet(0, controls[key]); });
        outlet(0, 'enable', enabled ? 1 : 0);
    }
}

function notifydeleted() { readTimeout.cancel(); }
