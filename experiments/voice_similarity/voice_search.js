'use strict';

const max = require('max-api');
const fs = require('fs');
const path = require('path');
const { createHash } = require('crypto');
const { setImmediate: yieldToMax } = require('timers/promises');
const { RATE, DIMENSIONS, GROUPS, VERSION, wave, resample, waveHeader, pcm, analyse, fragment } =
    require('./voice_features');

const cache = path.join(__dirname, '.cache');
const recordings = path.join(__dirname, 'recordings');
fs.mkdirSync(cache, { recursive: true });
const session = fs.mkdtempSync(path.join(cache, 'play-'));
process.on('exit', () => {
    // sfplay~ がファイルを開いたまま終了した場合はキャッシュに残る。
    try { fs.rmSync(session, { recursive: true, force: true }); } catch (_) {}
});

const modes = [
    { groups: [], shape: 'static' },
    { groups: [0, 2, 3, 5], shape: 'static' },
    { groups: [3, 6], shape: 'static' },
    { groups: [0, 1, 2, 3, 4, 5, 6], shape: 'change' },
    { groups: [0, 1, 2, 3, 4, 5, 6], shape: 'trajectory' }
];
const settings = { span: 200, step: 100, mode: 4, count: 12, diverse: 0, weights: GROUPS.map(() => 1) };
let folder, query, sources = [], fragments = [], position = 0, sequence = 0, recording;
let features = [], scales = [], plotDomain = 6000, candidates = [], previousSearch;

const out = (name, ...args) => max.outlet(name, ...args);
const status = message => out('status', message);
const clamp = (value, lo, hi) => Math.max(lo, Math.min(hi, value));
const ms = frames => frames * 1000 / RATE;
const maxPath = file => file.split(path.sep).join('/');
function nodePath(atoms) {
    const file = atoms.join(' ');
    if (process.platform !== 'darwin') return file;
    const split = file.indexOf(':/');
    if (split < 0) return file;
    const volume = '/Volumes/' + file.slice(0, split);
    return (fs.existsSync(volume) ? volume : '') + file.slice(split + 1);
}

function filesBelow(root) {
    const files = [];
    function walk(dir) {
        const entries = fs.readdirSync(dir, { withFileTypes: true }).sort((a, b) => a.name.localeCompare(b.name));
        for (const entry of entries) {
            const file = path.join(dir, entry.name);
            if (entry.isDirectory() && !['.cache', '.git'].includes(entry.name)) walk(file);
            if ((entry.isFile() || entry.isSymbolicLink() && fs.statSync(file, { throwIfNoEntry: false })?.isFile()) &&
                /\.wav$/i.test(entry.name)) files.push(file);
        }
    }
    walk(root);
    return files;
}

function identity(file) {
    const canonical = fs.realpathSync(file);
    const stat = fs.statSync(canonical);
    const key = stat.ino ? stat.dev + ':' + stat.ino :
        (process.platform === 'win32' ? canonical.toLowerCase() : canonical);
    return { canonical, stat, key };
}

function decode(file) {
    const { samples, rate } = wave(fs.readFileSync(file));
    return resample(samples, rate);
}

function cachedFrames(source, samples, force) {
    const { canonical, stat } = source;
    const hash = createHash('sha256').update(canonical).digest('hex');
    const file = path.join(cache, 'frames-v' + VERSION + '-' + hash + '.bin');
    const count = Math.max(1, Math.ceil(samples.length / 240)) * DIMENSIONS;
    if (!force && fs.existsSync(file)) {
        const bytes = fs.readFileSync(file);
        if (bytes.length === 16 + count * 4 && bytes.readDoubleLE(0) === stat.size &&
            bytes.readDoubleLE(8) === stat.mtimeMs) {
            return new Float32Array(bytes.buffer, bytes.byteOffset + 16, count);
        }
    }
    const values = analyse(samples);
    const header = Buffer.alloc(16);
    header.writeDoubleLE(stat.size, 0);
    header.writeDoubleLE(stat.mtimeMs, 8);
    const scratch = file + '.' + path.basename(session) + '.tmp';
    fs.writeFileSync(scratch, Buffer.concat([header, Buffer.from(values.buffer)]));
    fs.renameSync(scratch, file);
    return values;
}

async function writePack(file, build) {
    const fd = fs.openSync(file, 'wx');
    let frames = 0;
    try {
        fs.writeFileSync(fd, waveHeader(0));
        await build(samples => {
            const offset = frames;
            waveHeader(frames + samples.length);
            fs.writeFileSync(fd, pcm(samples));
            frames += samples.length;
            return offset;
        });
        if (frames % 2) fs.writeFileSync(fd, Buffer.alloc(1));
        fs.writeSync(fd, waveHeader(frames), 0, 44, 0);
    } finally {
        fs.closeSync(fd);
    }
}

async function loadCorpus(root, force = false) {
    await status('Corpus の WAV を確認中…');
    const input = filesBelow(root);
    const loaded = [], rejected = [];
    const gap = new Float32Array(RATE / 200);
    const pack = path.join(session, 'corpus-' + (++sequence) + '.wav');
    await writePack(pack, async append => {
        for (let i = 0; i < input.length; i++) {
            // ファイル間で Node のイベントループに戻り、Max の応答を処理する。
            await yieldToMax();
            const file = input[i];
            const name = maxPath(path.relative(root, file));
            if (i % 20 === 0) await status('Corpus 分析・再生素材準備  ' + i + ' / ' + input.length);
            let samples, source;
            try {
                source = identity(file);
                samples = decode(file);
            } catch (error) {
                rejected.push(name + ' (' + error.message + ')');
                continue;
            }
            const frames = cachedFrames(source, samples, force);
            if (loaded.length) append(gap);
            const base = append(samples);
            loaded.push({ key: source.key, name, frames, length: ms(samples.length), base: ms(base) });
        }
    });
    folder = root;
    sources = loaded;
    await status('Corpus の断片索引を準備中…');
    await rebuild();
    await out('corpusasset', loaded.length ? maxPath(pack) : '-');
    if (rejected.length) await max.post(rejected.join('\n'));
    await status('Corpus  ' + loaded.length + ' ファイル' + (rejected.length ? '　読込不可 ' + rejected.length + ' 件（Max Console）' : ''));
}

function coordinates(values) {
    let x = 0, y = 0;
    for (let bin = 0; bin < 4; bin++) {
        x += values[bin * DIMENSIONS + 24] / 4;
        y += values[bin * DIMENSIONS + 28] / 4;
    }
    return [x, y];
}

function chartPosition(values) {
    const [x, y] = coordinates(values);
    return [clamp(x / plotDomain, 0, 1), y];
}

function representation(values, shape) {
    if (shape === 'trajectory') return values;
    const result = new Float32Array(shape === 'static' ? DIMENSIONS : 3 * DIMENSIONS);
    for (let k = 0; k < DIMENSIONS; k++) {
        if (shape === 'static') {
            for (let bin = 0; bin < 4; bin++) result[k] += values[bin * DIMENSIONS + k] / 4;
        } else {
            for (let bin = 0; bin < 3; bin++) {
                result[bin * DIMENSIONS + k] = values[(bin + 1) * DIMENSIONS + k] - values[bin * DIMENSIONS + k];
            }
        }
    }
    return result;
}

const shapes = ['static', 'change', 'trajectory'];
function inverseVariance(rows, size) {
    const mean = new Float64Array(size), m2 = new Float64Array(size);
    for (let i = 0; i < rows.length; i++) {
        for (let k = 0; k < size; k++) {
            const difference = rows[i][k] - mean[k];
            mean[k] += difference / (i + 1);
            m2[k] += difference * (rows[i][k] - mean[k]);
        }
    }
    const scale = new Float64Array(size);
    for (let k = 0; k < size; k++) {
        const variance = m2[k] / Math.max(1, rows.length);
        // ほぼ定数の軸を増幅しない。
        const floor = 1e-10 * Math.max(1, mean[k] ** 2);
        scale[k] = variance > floor ? 1 / variance : 0;
    }
    return scale;
}

async function rebuild() {
    fragments = [];
    let xMax = 0;
    for (const [sourceIndex, source] of sources.entries()) {
        const end = Math.max(0, Math.floor(source.length - settings.span));
        for (let start = 0;; start = Math.min(end, start + settings.step)) {
            const values = fragment(source.frames, start, settings.span);
            const [x] = coordinates(values);
            xMax = Math.max(xMax, x);
            fragments.push({ id: fragments.length, values, start, sourceIndex });
            if (start === end) break;
        }
    }
    features = shapes.map(shape => fragments.map(item => representation(item.values, shape)));
    scales = features.map((rows, i) => inverseVariance(rows, DIMENSIONS * [1, 3, 4][i]));
    plotDomain = Math.max(1000, Math.ceil(xMax / 500) * 500);
    await out('counts', sources.length, fragments.length);
    await out('plotreset', plotDomain);
    const stride = Math.max(1, Math.ceil(fragments.length / 6000));
    let batch = [];
    for (let i = 0; i < fragments.length; i += stride) {
        batch.push(i, ...chartPosition(fragments[i].values));
        if (batch.length >= 180) {
            await out('points', ...batch);
            batch = [];
        }
    }
    if (batch.length) await out('points', ...batch);
    await out('plotdone');
    await search(true);
}

async function loadQuery(file, keepPosition = false) {
    const source = identity(file);
    const samples = decode(file);
    const frames = analyse(samples);
    const pack = path.join(session, 'query-' + (++sequence) + '.wav');
    await writePack(pack, append => append(samples));
    query = { file, key: source.key, frames, length: ms(samples.length) };
    if (!keepPosition) position = 0;
    const envelope = [];
    const sections = Math.min(300, samples.length);
    for (let i = 0; i < sections; i++) {
        let lo = 1, hi = -1;
        for (let j = Math.floor(i * samples.length / sections); j < Math.floor((i + 1) * samples.length / sections); j++) {
            lo = Math.min(lo, samples[j]); hi = Math.max(hi, samples[j]);
        }
        envelope.push(lo, hi);
    }
    await out('queryasset', maxPath(pack), path.basename(file), query.length, position);
    await out('waveclear');
    for (let i = 0; i < envelope.length; i += 120) await out('wavepart', ...envelope.slice(i, i + 120));
    await out('wavedone');
    await search(true);
    await status('Query  ' + path.basename(file));
}

function distanceAxes(mode, scale) {
    const axes = [];
    let denominator = 0;
    for (const g of mode.groups) {
        const [first, count] = GROUPS[g];
        const indices = [];
        for (let bin = 0; bin < scale.length / DIMENSIONS; bin++) {
            for (let k = first; k < first + count; k++) {
                const index = bin * DIMENSIONS + k;
                if (scale[index] > 0) indices.push(index);
            }
        }
        if (indices.length && settings.weights[g] > 0) {
            denominator += settings.weights[g];
            for (const index of indices) axes.push([index, scale[index] * settings.weights[g] / indices.length]);
        }
    }
    return { axes, denominator };
}

async function search(force = false) {
    const start = query ? Math.round(position * Math.max(0, Math.floor(query.length - settings.span))) : 0;
    if (!force && start === previousSearch) return;
    previousSearch = start;
    candidates = [];
    await out('resultstart');
    if (!query) return out('resultend');
    const values = fragment(query.frames, start, settings.span);
    await out('cursor', position, start, ...chartPosition(values));
    if (!fragments.length) return out('resultend');
    const mode = modes[settings.mode];
    const shape = shapes.indexOf(mode.shape);
    const { axes, denominator } = distanceAxes(mode, scales[shape]);
    const target = representation(values, mode.shape);
    const ranked = [];
    for (const f of fragments) {
        if (sources[f.sourceIndex].key === query.key && f.start === start) continue;
        let distance = Math.random();
        if (settings.mode !== 0) {
            distance = 0;
            const row = features[shape][f.id];
            for (const [k, weight] of axes) distance += weight * (row[k] - target[k]) ** 2;
            distance = axes.length ? Math.sqrt(distance / denominator) : Infinity;
        }
        ranked.push({ f, distance });
    }
    ranked.sort((a, b) => (a.distance === b.distance ? a.f.id - b.f.id : a.distance - b.distance));
    if (settings.diverse) {
        const seen = new Set();
        for (const entry of ranked) {
            if (seen.has(entry.f.sourceIndex)) continue;
            seen.add(entry.f.sourceIndex);
            candidates.push(entry);
            if (candidates.length === settings.count) break;
        }
    } else {
        candidates = ranked.slice(0, settings.count);
    }
    for (const { f, distance } of candidates) {
        const source = sources[f.sourceIndex];
        const score = settings.mode === 0 || !Number.isFinite(distance) ? '-' : (1 / (1 + distance)).toFixed(4);
        await out('candidate', f.id, f.start, source.base + f.start, source.length - f.start, score,
            ...chartPosition(f.values), source.name);
    }
    await out('resultend');
}

async function finishRecording() {
    const file = recording;
    if (!file) return;
    recording = undefined;
    let lastError;
    for (let attempt = 0; attempt < 15; attempt++) {
        try { await loadQuery(file); return; }
        catch (error) { lastError = error; }
        await new Promise(resolve => setTimeout(resolve, 100));
    }
    throw Error('録音 WAV を読み込めません。DSP と入力を確認してください。' + lastError.message);
}

let queue = Promise.resolve();
const operations = new Set(['query', 'corpus', 'reanalyse', 'recorded', 'geometry']);
function handle(name, action) {
    max.addHandler(name, (...args) => {
        queue = queue.then(async () => {
            try {
                await action(...args);
            } catch (error) {
                if (name === 'record' || name === 'recorded') await out('recordfailed');
                await status('エラー  ' + error.message);
            } finally {
                if (operations.has(name)) await out('operationdone');
            }
        }).catch(error => console.error(error));
    });
}

handle('hello', () => out('online'));
handle('query', (...atoms) => loadQuery(nodePath(atoms)));
handle('corpus', (...atoms) => loadCorpus(nodePath(atoms)));
handle('position', f => { position = clamp(f, 0, 1); return search(); });
handle('geometry', async (span, step) => {
    settings.span = span;
    settings.step = step;
    await rebuild();
    await status('分析区間  ' + span + ' ms  /  取得間隔  ' + step + ' ms');
});
handle('mode', n => { settings.mode = n; return search(true); });
handle('count', n => { settings.count = n; return search(true); });
handle('diverse', n => { settings.diverse = n; return search(true); });
handle('weight', (i, n) => { settings.weights[i] = n; return search(true); });
handle('rerank', () => search(true));
handle('reanalyse', async () => {
    if (folder) await loadCorpus(folder, true);
    if (query) await loadQuery(query.file, true);
    if (!folder && !query) await status('Query または Corpus を指定してください');
});
handle('preview', id => {
    const item = fragments[id];
    if (!item) return;
    const source = sources[item.sourceIndex];
    const start = source.base + item.start;
    const length = Math.min(settings.span, source.length - item.start);
    return out('fragmentplay', id, start, start + length);
});
handle('record', length => {
    if (recording) return;
    fs.mkdirSync(recordings, { recursive: true });
    recording = path.join(recordings, 'query-' + Date.now() + '-' + path.basename(session) + '.wav');
    return out('recordpath', maxPath(recording), length);
});
handle('recorded', finishRecording);
out('online').catch(error => console.error(error));
