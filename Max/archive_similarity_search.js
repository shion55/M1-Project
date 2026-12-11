'use strict';

const { DIMENSIONS, GROUPS, fragment } = require('./voice_features');

const modes = [
    { groups: [], shape: 'static' },
    { groups: [0, 2, 3, 5], shape: 'static' },
    { groups: [3, 6], shape: 'static' },
    { groups: [0, 1, 2, 3, 4, 5, 6], shape: 'change' },
    { groups: [0, 1, 2, 3, 4, 5, 6], shape: 'trajectory' }
];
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

function distanceAxes(mode, scale, weights) {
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
        if (indices.length && weights[g] > 0) {
            denominator += weights[g];
            for (const index of indices) axes.push([index, scale[index] * weights[g] / indices.length]);
        }
    }
    return { axes, denominator };
}

function starts(length, span, step) {
    const last = Math.max(0, Math.floor(length - span));
    const result = [];
    for (let start = 0;; start = Math.min(last, start + step)) {
        result.push(start);
        if (start === last) return result;
    }
}

function plotPoint(values) {
    let centroid = 0, periodicity = 0;
    for (let bin = 0; bin < 4; bin++) {
        centroid += values[bin * DIMENSIONS + 24] / 4;
        periodicity += values[bin * DIMENSIONS + 28] / 4;
    }
    return [centroid, periodicity];
}

async function index(files, settings, yieldWork, cancelled) {
    const mode = modes[settings.mode];
    const rows = [], fragments = [];
    for (const file of files) {
        if (cancelled()) return;
        for (const start of starts(file.length, settings.span, settings.step)) {
            const values = fragment(file.frames, start, settings.span);
            fragments.push({ file: file.id, start, point: plotPoint(values) });
            if (settings.mode !== 0) {
                rows.push(representation(values, mode.shape));
            }
        }
        await yieldWork();
    }
    if (settings.mode === 0) return { fragments, rows, mode };
    const size = DIMENSIONS * [1, 3, 4][shapes.indexOf(mode.shape)];
    const { axes, denominator } = distanceAxes(mode, inverseVariance(rows, size), settings.weights);
    return { fragments, rows, mode, axes, denominator };
}

function rank(indexed, queryFrames, start, settings, random = Math.random) {
    const { fragments, rows, mode, axes, denominator } = indexed;
    if (!fragments.length) return [];
    const target = settings.mode ? representation(fragment(queryFrames, start, settings.span), mode.shape) : null;
    const ranked = fragments.map((_, id) => {
        if (!settings.mode) return { id, distance: random() };
        let distance = 0;
        for (const [k, weight] of axes) distance += weight * (rows[id][k] - target[k]) ** 2;
        return { id, distance: axes.length ? Math.sqrt(distance / denominator) : Infinity };
    });
    ranked.sort((a, b) => a.distance === b.distance ? a.id - b.id : a.distance - b.distance);
    return ranked.slice(0, settings.count).map(({ id, distance }) => ({
        ...fragments[id], score: settings.mode && Number.isFinite(distance) ?
            Number((1 / (1 + distance)).toFixed(4)) : '-'
    }));
}

module.exports = { starts, index, rank, plotPoint };
