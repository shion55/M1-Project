'use strict';

const RATE = 24000;
const HOP = 10;
const WINDOW = 600;
const FFT_SIZE = 2048;
const BINS = 513; // 音色は DC を除く 0–6 kHz。周期性には全帯域を使う。
const GROUPS = [
    [0, 12], [12, 12], [24, 1], [25, 1], [26, 1], [27, 1], [28, 1]
];
const DIMENSIONS = 29;
const VERSION = 1;

function wave(buffer) {
    if (buffer.length < 12 || buffer.toString('ascii', 0, 4) !== 'RIFF' ||
        buffer.toString('ascii', 8, 12) !== 'WAVE') throw Error('RIFF WAV required');
    if (buffer.readUInt32LE(4) + 8 > buffer.length) throw Error('incomplete RIFF');
    let format, data;
    for (let at = 12; at + 8 <= buffer.length;) {
        const size = buffer.readUInt32LE(at + 4);
        const end = at + 8 + size;
        if (end > buffer.length) throw Error('incomplete WAV chunk');
        const kind = buffer.toString('ascii', at, at + 4);
        if (kind === 'fmt ') format = buffer.subarray(at + 8, end);
        if (kind === 'data' && !data) data = buffer.subarray(at + 8, end);
        at = end + (size % 2);
    }
    if (!data || !format || format.length < 16) throw Error('missing fmt/data');
    const encoding = format.readUInt16LE(0);
    const type = encoding === 65534 && format.length >= 40 ? format.readUInt16LE(24) : encoding;
    const channels = format.readUInt16LE(2);
    const rate = format.readUInt32LE(4);
    const align = format.readUInt16LE(12);
    const bits = format.readUInt16LE(14);
    if (!rate || !channels || align !== channels * bits / 8 || !data.length) throw Error('invalid/empty WAV');
    let read;
    if (type === 1 && bits === 8) read = at => (data[at] - 128) / 128;
    if (type === 1 && [16, 24, 32].includes(bits)) {
        read = at => data.readIntLE(at, bits / 8) / (2 ** (bits - 1));
    }
    if (type === 3 && bits === 32) read = at => data.readFloatLE(at);
    if (type === 3 && bits === 64) read = at => data.readDoubleLE(at);
    if (!read) throw Error('unsupported WAV codec');
    const samples = new Float32Array(Math.floor(data.length / align));
    if (!samples.length) throw Error('empty WAV');
    for (let i = 0; i < samples.length; i++) {
        let sum = 0;
        for (let ch = 0; ch < channels; ch++) {
            const sample = read(i * align + ch * bits / 8);
            if (Number.isFinite(sample)) sum += sample;
        }
        samples[i] = sum / channels;
    }
    return { samples, rate };
}

function resample(samples, rate) {
    if (rate === RATE) return samples;
    const ratio = rate / RATE;
    const cutoff = Math.min(1, 1 / ratio) * 0.94;
    const radius = Math.ceil(12 / cutoff);
    const phases = 256;
    const kernels = Array.from({ length: phases }, (_, phase) => {
        const kernel = new Float64Array(radius * 2);
        for (let k = 0; k < kernel.length; k++) {
            const x = k - radius + 1 - phase / phases;
            const sinc = x === 0 ? cutoff : Math.sin(Math.PI * x * cutoff) / (Math.PI * x);
            kernel[k] = sinc * (0.5 + 0.5 * Math.cos(Math.PI * x / radius));
        }
        return kernel;
    });
    const result = new Float32Array(Math.max(1, Math.round(samples.length / ratio)));
    for (let i = 0; i < result.length; i++) {
        const at = i * ratio;
        const whole = Math.floor(at);
        const kernel = kernels[Math.floor((at - whole) * phases)];
        let sum = 0, weight = 0;
        for (let k = 0; k < kernel.length; k++) {
            const input = whole + k - radius + 1;
            if (input < 0 || input >= samples.length) continue;
            sum += kernel[k] * samples[input];
            weight += kernel[k];
        }
        result[i] = weight ? sum / weight : 0;
    }
    return result;
}

function waveHeader(frames) {
    const bytes = frames * 3;
    if (bytes > 0xffffffff - 37) throw Error('Corpus exceeds RIFF size limit');
    const header = Buffer.alloc(44);
    header.write('RIFF');
    header.writeUInt32LE(bytes + 36 + bytes % 2, 4);
    header.write('WAVEfmt ', 8);
    header.writeUInt32LE(16, 16);
    header.writeUInt16LE(1, 20);
    header.writeUInt16LE(1, 22);
    header.writeUInt32LE(RATE, 24);
    header.writeUInt32LE(RATE * 3, 28);
    header.writeUInt16LE(3, 32);
    header.writeUInt16LE(24, 34);
    header.write('data', 36);
    header.writeUInt32LE(bytes, 40);
    return header;
}

function pcm(samples) {
    const bytes = Buffer.allocUnsafe(samples.length * 3);
    for (let i = 0; i < samples.length; i++) {
        const value = Math.max(-8388608, Math.min(8388607, Math.round(samples[i] * 8388608)));
        bytes.writeIntLE(value, i * 3, 3);
    }
    return bytes;
}

const bits = Math.log2(FFT_SIZE);
const reverse = Array.from({ length: FFT_SIZE }, (_, n) => {
    let result = 0;
    for (let j = 0; j < bits; j++) result = (result << 1) | ((n >> j) & 1);
    return result;
});
const cos = Array.from({ length: FFT_SIZE / 2 }, (_, n) => Math.cos(-2 * Math.PI * n / FFT_SIZE));
const sin = Array.from({ length: FFT_SIZE / 2 }, (_, n) => Math.sin(-2 * Math.PI * n / FFT_SIZE));
const hann = Array.from({ length: WINDOW }, (_, n) => 0.5 - 0.5 * Math.cos(2 * Math.PI * n / (WINDOW - 1)));
const hz = bin => bin * RATE / FFT_SIZE;
const mel = frequency => 2595 * Math.log10(1 + frequency / 700);
const filters = Array.from({ length: 26 }, (_, i) => {
    const step = (mel(6000) - mel(50)) / 27;
    const center = mel(50) + (i + 1) * step;
    const filter = [];
    for (let bin = 1; bin < BINS; bin++) {
        const weight = 1 - Math.abs(mel(hz(bin)) - center) / step;
        if (weight > 0) filter.push([bin, weight]);
    }
    return filter;
});
const dct = Array.from({ length: 12 }, (_, k) =>
    filters.map((_, i) => Math.cos(Math.PI * (k + 1) * (i + 0.5) / filters.length)));
const tiltBins = [];
for (let bin = 1; bin < BINS; bin++) if (hz(bin) >= 200) tiltBins.push(bin);
const logHz = tiltBins.map(bin => Math.log2(hz(bin)));
const logMean = logHz.reduce((a, b) => a + b, 0) / logHz.length;
const tiltDenominator = logHz.reduce((sum, f) => sum + (f - logMean) ** 2, 0);

function fft(real, imag) {
    for (let i = 0; i < FFT_SIZE; i++) {
        const j = reverse[i];
        if (j > i) {
            const value = real[i]; real[i] = real[j]; real[j] = value;
        }
    }
    imag.fill(0);
    for (let size = 2; size <= FFT_SIZE; size *= 2) {
        const half = size / 2;
        const step = FFT_SIZE / size;
        for (let start = 0; start < FFT_SIZE; start += size) {
            for (let j = 0; j < half; j++) {
                const a = start + j, b = a + half;
                const c = cos[j * step], s = sin[j * step];
                const r = real[b] * c - imag[b] * s;
                const q = real[b] * s + imag[b] * c;
                real[b] = real[a] - r; imag[b] = imag[a] - q;
                real[a] += r; imag[a] += q;
            }
        }
    }
}

function analyse(samples) {
    const count = Math.max(1, Math.ceil(samples.length / (RATE * HOP / 1000)));
    const values = new Float32Array(count * DIMENSIONS);
    const real = new Float64Array(FFT_SIZE), imag = new Float64Array(FFT_SIZE);
    const prefix = new Float64Array(WINDOW + 1);
    const power = new Float64Array(BINS), previous = new Float64Array(BINS);
    const melLogs = new Float64Array(filters.length);
    for (let i = 0; i < count; i++) {
        const offset = i * DIMENSIONS;
        const start = i * RATE * HOP / 1000 - WINDOW / 2;
        let mean = 0;
        for (let n = 0; n < WINDOW; n++) mean += samples[start + n] || 0;
        mean /= WINDOW;
        real.fill(0);
        for (let n = 0; n < WINDOW; n++) {
            real[n] = ((samples[start + n] || 0) - mean) * hann[n];
            prefix[n + 1] = prefix[n] + real[n] ** 2;
        }
        fft(real, imag);
        let total = 0;
        for (let b = 1; b < BINS; b++) {
            power[b] = real[b] ** 2 + imag[b] ** 2;
            total += power[b];
        }
        let centroid = 0, logPower = 0, flux = 0, tilt = 0;
        for (let b = 1; b < BINS; b++) {
            power[b] = total > 0 ? power[b] / total : 1 / (BINS - 1);
            centroid += hz(b) * power[b];
            logPower += Math.log(Math.max(1e-12, power[b]));
            if (i > 0) flux += Math.max(0, Math.sqrt(power[b]) - Math.sqrt(previous[b])) ** 2;
        }
        previous.set(power);
        for (let k = 0; k < filters.length; k++) {
            let band = 0, sum = 0;
            for (const [bin, weight] of filters[k]) { band += power[bin] * weight; sum += weight; }
            melLogs[k] = Math.log(Math.max(1e-12, band / sum));
        }
        for (let k = 0; k < dct.length; k++) {
            values[offset + k] = dct[k].reduce((sum, basis, j) => sum + basis * melLogs[j], 0);
        }
        for (let j = 0; j < tiltBins.length; j++) {
            tilt += (logHz[j] - logMean) * 10 * Math.log10(Math.max(1e-12, power[tiltBins[j]]));
        }
        for (let b = 0; b < FFT_SIZE; b++) real[b] = real[b] ** 2 + imag[b] ** 2;
        fft(real, imag);
        const correlation = lag => {
            const norm = Math.sqrt(prefix[WINDOW - lag] * Math.max(0, prefix[WINDOW] - prefix[lag]));
            return norm > 0 ? real[lag] / (FFT_SIZE * norm) : 0;
        };
        let periodic = 0, left = correlation(59), peak = correlation(60);
        for (let lag = 60; lag <= 312; lag++) {
            const right = correlation(lag + 1);
            if (peak > left && peak >= right) periodic = Math.max(periodic, peak);
            left = peak; peak = right;
        }
        values.set([centroid, Math.exp(logPower / (BINS - 1)) * (BINS - 1),
            Math.sqrt(flux), tilt / tiltDenominator, Math.min(1, periodic)], offset + 24);
    }
    for (let i = 0; i < count; i++) {
        for (let k = 0; k < 12; k++) {
            const at = n => values[Math.min(count - 1, Math.max(0, n)) * DIMENSIONS + k];
            values[i * DIMENSIONS + 12 + k] = ((at(i + 1) - at(i - 1)) + 2 * (at(i + 2) - at(i - 2))) / 10;
        }
    }
    return values;
}

function fragment(values, start, duration) {
    const result = new Float32Array(DIMENSIONS * 4);
    const last = values.length / DIMENSIONS - 1;
    for (let bin = 0; bin < 4; bin++) {
        const begin = start + duration * bin / 4;
        const end = begin + duration / 4;
        // 各ビンは中心が入るフレームの平均。空ならビン中央に最も近いフレーム。
        const first = Math.min(last, Math.ceil(begin / HOP));
        const limit = Math.min(last + 1, Math.ceil(end / HOP));
        const target = bin * DIMENSIONS;
        if (first >= limit) {
            const center = Math.min(last, Math.round((begin + end) / (2 * HOP)));
            result.set(values.subarray(center * DIMENSIONS, (center + 1) * DIMENSIONS), target);
            continue;
        }
        for (let i = first; i < limit; i++) {
            for (let k = 0; k < DIMENSIONS; k++) result[target + k] += values[i * DIMENSIONS + k];
        }
        for (let k = 0; k < DIMENSIONS; k++) result[target + k] /= limit - first;
    }
    return result;
}

module.exports = { RATE, HOP, DIMENSIONS, GROUPS, VERSION, wave, resample, waveHeader, pcm, analyse, fragment };
