'use strict';

const max = require('max-api');
const fs = require('node:fs/promises');
const path = require('node:path');
const { createHash } = require('node:crypto');
const { performance } = require('node:perf_hooks');
const { setImmediate: yieldWork } = require('node:timers/promises');
const { DIMENSIONS, HOP, RATE, VERSION, wave, resample, analyse, fragment } = require('./voice_features');
const { starts, index, rank, plotPoint } = require('./archive_similarity_search');

const archive = path.join(__dirname, 'recordings');
const cacheDir = path.join(archive, '.archive_similarity_cache');
const settings = { mode: 1, span: 200, step: 100, count: 12, weights: Array(7).fill(1) };
let enabled = false;
let take = 0;
let revision = 0;
let input, query, snapshot;
let queue = Promise.resolve();
let activeFiles = new Map();
let timer;
let publishedBank;
let publishedPlot;
let publishedQueryPlot;
let archiveCutoff = Infinity;

const send = (...args) => max.outlet(...args);
const digest = value => createHash('sha256').update(value).digest('hex');
const clamp = (value, low, high) => Math.min(high, Math.max(low, value));

function report(error) {
    return send('analysis_status', '類似検索エラー  ' + error.message).catch(console.error);
}

async function sourceFiles(before = Infinity) {
    const entries = await fs.readdir(archive, { withFileTypes: true }).catch(error => {
        if (error.code === 'ENOENT') return [];
        throw error;
    });
    const sources = [];
    for (const entry of entries.sort((a, b) => a.name.localeCompare(b.name))) {
        if (!entry.isFile() || !/^speech_\d+\.wav$/i.test(entry.name)) continue;
        const file = path.join(archive, entry.name);
        const stat = await fs.stat(file).catch(error => {
            if (error.code === 'ENOENT') return null;
            throw error;
        });
        if (!stat || stat.mtimeMs >= before) continue;
        sources.push({ id: entry.name, path: file.split(path.sep).join('/'),
            fingerprint: digest(file + '\n' + stat.size + '\n' + stat.mtimeMs) });
    }
    return sources;
}

async function getFrames(source, samples) {
    const filename = path.join(cacheDir, 'v' + VERSION + '-' + source.fingerprint + '.bin');
    const count = Math.ceil(samples.length / (RATE * HOP / 1000)) * DIMENSIONS;
    const bytes = await fs.readFile(filename).catch(error => {
        if (error.code === 'ENOENT') return null;
        throw error;
    });
    if (bytes && bytes.length === 4 * count) {
        return new Float32Array(bytes.buffer, bytes.byteOffset, count);
    }
    const frames = analyse(samples);
    await fs.mkdir(cacheDir, { recursive: true });
    const temporary = filename + '.' + process.pid + '.tmp';
    await fs.writeFile(temporary, Buffer.from(frames.buffer));
    await fs.rename(temporary, filename);
    return frames;
}

async function prepare(sources, cancelled) {
    const loaded = new Map();
    for (const source of sources) {
        if (cancelled()) return;
        let file = activeFiles.get(source.fingerprint);
        if (!file) {
            let wav;
            try {
                wav = wave(await fs.readFile(source.path));
            } catch (error) {
                await max.post('[archive similarity] ' + source.id + ' ' + error.message);
                continue;
            }
            const length = wav.samples.length * 1000 / wav.rate;
            file = { ...source, length, frames: await getFrames(source, resample(wav.samples, wav.rate)) };
        }
        loaded.set(source.fingerprint, file);
        await yieldWork();
    }
    if (cancelled()) return;
    activeFiles = loaded;
    const files = [...loaded.values()];
    return { files, bank: 'archive_' + digest([...loaded.keys()].join('\n')).slice(0, 20) };
}

function schedule() {
    const requested = ++revision;
    clearTimeout(timer);
    if (!enabled && !query) return;
    timer = setTimeout(() => {
        queue = queue.then(() => calculate(requested)).catch(report);
    }, 40);
}

async function calculate(requested) {
    const cancelled = () => requested !== revision;
    if (cancelled()) return;
    const start = performance.now();
    const clip = query;
    const config = { ...settings, weights: settings.weights.slice() };
    let positions;
    if (clip) {
        if (!clip.features) clip.features = analyse(resample(clip.samples, clip.rate));
        const plotKey = clip.id + '_' + config.span + '_' + config.step;
        if (!clip.plot || clip.plot.key !== plotKey) {
            positions = starts(clip.length, config.span, config.step);
            const points = [];
            for (const position of positions) {
                points.push(position, ...plotPoint(fragment(clip.features, position, config.span)));
                if (points.length % 180 === 0) {
                    await yieldWork();
                    if (cancelled()) return;
                }
            }
            clip.plot = { key: plotKey, positions, points };
        }
        positions = clip.plot.positions;
        if (publishedQueryPlot !== plotKey) {
            await send('query_plot_begin', clip.id, plotKey);
            for (let i = 0; i < clip.plot.points.length; i += 180) {
                if (cancelled()) return;
                await send('query_plot_points', plotKey, ...clip.plot.points.slice(i, i + 180));
            }
            if (cancelled()) return;
            await send('query_plot_end', clip.id, plotKey);
            publishedQueryPlot = plotKey;
        }
    }
    if (!enabled || cancelled()) return;
    const sources = await (snapshot || (snapshot = sourceFiles(archiveCutoff).catch(error => ({ error }))));
    if (sources.error) {
        snapshot = undefined;
        throw sources.error;
    }
    if (cancelled()) return;
    const prepared = await prepare(sources, cancelled);
    if (!prepared || cancelled()) return;
    const { files, bank } = prepared;
    if (bank !== publishedBank) {
        await send('manifest_begin', bank);
        for (const file of files) {
            if (cancelled()) return;
            await send('manifest_file', bank, file.id, file.path, file.length);
        }
        await send('manifest_end', bank);
        publishedBank = bank;
    }
    if (cancelled()) return;
    const plotKey = bank + '_' + config.span + '_' + config.step;
    if (!clip && plotKey === publishedPlot) {
        await send('analysis_status', '過去録音  ' + files.length + ' 本');
        return;
    }
    const indexed = await index(files, config, yieldWork, cancelled);
    if (!indexed || cancelled()) return;
    if (plotKey !== publishedPlot) {
        await send('plot_begin', plotKey);
        const stride = Math.max(1, Math.ceil(indexed.fragments.length / 6000));
        let points = [];
        for (let i = 0; i < indexed.fragments.length; i += stride) {
            if (cancelled()) return;
            points.push(...indexed.fragments[i].point);
            if (points.length >= 180) {
                await send('plot_points', plotKey, ...points);
                points = [];
            }
        }
        if (points.length) await send('plot_points', plotKey, ...points);
        if (cancelled()) return;
        await send('plot_end', plotKey);
        publishedPlot = plotKey;
    }
    if (!clip) {
        await send('analysis_status', '過去録音  ' + files.length + ' 本');
        return;
    }
    const rows = [];
    for (const position of positions) {
        if (cancelled()) return;
        const matches = rank(indexed, clip.features, position, config);
        rows.push([position, matches.length,
            ...matches.flatMap(item => [item.file, item.start, item.score, ...item.point])]);
        await yieldWork();
    }
    const elapsed = performance.now() - start;
    await send('table_begin', clip.id, requested, bank, rows.length);
    let batch = [];
    for (const row of rows) {
        if (cancelled()) return;
        if (batch.length && batch.length + row.length > 240) {
            await send('table_rows', requested, ...batch);
            batch = [];
        }
        batch.push(...row);
    }
    if (batch.length) await send('table_rows', requested, ...batch);
    if (!cancelled()) {
        await send('table_end', clip.id, requested, bank, Math.round(elapsed));
        await send('analysis_status', files.length + ' 本 / ' + indexed.fragments.length +
            ' 断片　候補表 ' + rows.length + ' 行');
    }
}

function setEnabled(value) {
    enabled = value === 1;
    if (!enabled) activeFiles.clear();
    if (enabled && !snapshot) snapshot = sourceFiles(archiveCutoff).catch(error => ({ error }));
}

max.addHandler('enable', value => {
    setEnabled(value);
    schedule();
});
max.addHandler('settings_batch', (on, mode, span, step, count, ...weights) => {
    if (weights.length !== 7 || ![on, mode, span, step, count, ...weights].every(Number.isFinite)) return;
    const next = {
        mode: clamp(Math.round(mode), 0, 4),
        span: clamp(Math.round(span), 40, 2000),
        step: clamp(Math.round(step), 10, 2000),
        count: clamp(Math.round(count), 1, 100),
        weights: weights.map(n => clamp(n, 0, 5))
    };
    if (enabled === (on === 1) && settings.mode === next.mode && settings.span === next.span &&
        settings.step === next.step && settings.count === next.count &&
        settings.weights.every((weight, i) => weight === next.weights[i])) return;
    Object.assign(settings, next);
    setEnabled(on);
    schedule();
});
max.addHandler('reset_take', (id, before) => {
    take = id;
    input = query = undefined;
    publishedQueryPlot = undefined;
    archiveCutoff = /^t_\d+$/.test(before) ? Number(before.slice(2)) : Infinity;
    snapshot = sourceFiles(archiveCutoff).catch(error => ({ error }));
    schedule();
});
max.addHandler('query_begin', (id, rate, count) => {
    if (id !== take || !Number.isInteger(rate) || rate < 8000 || rate > 384000 ||
        !Number.isInteger(count) || count < 1 || count > rate * 10.5) return;
    input = { id, rate, length: count * 1000 / rate, samples: new Float32Array(count), offset: 0 };
});
max.addHandler('query_chunk', (id, ...samples) => {
    if (!input || input.id !== id || input.offset + samples.length > input.samples.length) return;
    input.samples.set(samples, input.offset);
    input.offset += samples.length;
});
max.addHandler('query_end', id => {
    if (!input || input.id !== id || input.offset !== input.samples.length) return;
    query = input;
    input = undefined;
    schedule();
});
max.addHandler('mode', n => { settings.mode = clamp(Math.round(n), 0, 4); schedule(); });
max.addHandler('span', n => { settings.span = clamp(Math.round(n), 40, 2000); schedule(); });
max.addHandler('step', n => { settings.step = clamp(Math.round(n), 10, 2000); schedule(); });
max.addHandler('count', n => { settings.count = clamp(Math.round(n), 1, 100); schedule(); });
max.addHandler('weight', (i, n) => {
    if (i >= 0 && i < settings.weights.length) settings.weights[i] = clamp(n, 0, 5);
    schedule();
});
max.addHandler('recalculate', schedule);
send('online').catch(console.error);
