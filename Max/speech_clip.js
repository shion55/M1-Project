// Runs in Max v8. Only speech timestamps cross back from the Python process.
inlets = 1;
outlets = 2; // VAD、切り出し済み Query

let raw = null;
let playback = null;
let takeId = 0;
let recording = false;
let waitingForStop = false;
let ready = false;
let pending = null;
let queryTransfer = null;
const exportTask = new Task(exportRecording, this);
const sendTask = new Task(sendAudio, this);
const queryTask = new Task(sendQuery, this);
// MuBu's array append can wrap the frame count at 65,536.
const APPEND_FRAMES = 16384;

function invalidate() {
    ++takeId;
    waitingForStop = false;
    pending = null;
    ready = false;
    exportTask.cancel();
    sendTask.cancel();
    queryTask.cancel();
    queryTransfer = null;
    outlet(1, "reset_take", takeId);
    outlet(0, "cancel");
    messnamed("speech_clip_ready", 0);
    if (!playback) playback = new MubuJS("voiceDB");
    const track = playback.gettrack(1, "audio");
    if (track) {
        track.clear();
        track.release();
    }
}

function record(value) {
    const on = value === 1;
    if (on === recording) return;
    recording = on;
    if (on) {
        invalidate();
        return;
    }
    waitingForStop = true;
    // Use the done outlet when available. The fallback covers a recorder that
    // already reached its time limit before the user pressed Stop.
    exportTask.schedule(100);
}

function recorder_done() {
    if (!waitingForStop) return;
    exportTask.cancel();
    exportTask.schedule(0);
}

function experience(value) {
    if (value !== 0) return;
    recording = false;
    invalidate();
}

function exportRecording() {
    if (!waitingForStop) return;
    waitingForStop = false;
    if (!raw) raw = new MubuJS("voiceRaw");
    const track = raw.gettrack(1, "audio");
    if (!track) {
        post("[speech] No recorded audio track.\n");
        return;
    }
    try {
        const rate = Math.round(track.samplerate);
        const samples = track.getmxcolumn(1);
        if (!samples || !samples.length || !Number.isFinite(rate) || rate <= 0) return;
        pending = { id: takeId, rate, samples, sent: 0 };
        outlet(0, "audio_begin", pending.id, rate, samples.length);
        sendTask.schedule(0);
    } catch (error) {
        post("[speech] Could not read the recording: " + error.message + "\n");
    } finally {
        track.release();
    }
}

function sendAudio() {
    const request = pending;
    if (!request) return;
    for (let i = 0; i < 8 && request.sent < request.samples.length; i++) {
        const chunk = Array.from(request.samples.slice(request.sent, request.sent + 512));
        request.sent += chunk.length;
        outlet(0, ["audio_chunk", request.id, ...chunk]);
    }
    if (request !== pending) return;
    if (request.sent < request.samples.length) sendTask.schedule(1);
    else outlet(0, "audio_end", request.id);
}

function vad_empty(id) {
    if (!pending || pending.id !== id) return;
    pending = null;
    post("[speech] No speech detected.\n");
}

function vad_failed(id) {
    if (!pending || pending.id !== id) return;
    pending = null;
    post("[speech] Analysis failed. The recording was not played or saved.\n");
}

function vad_result(id, ...boundaries) {
    if (!pending || pending.id !== id) return;
    const { samples, rate } = pending;
    pending = null;
    const clip = [];
    let previousEnd = 0;
    for (let i = 0; i < boundaries.length; i += 2) {
        const start = boundaries[i];
        const end = boundaries[i + 1];
        if (!Number.isInteger(start) || !Number.isInteger(end) ||
            start < previousEnd || end <= start || end > samples.length) {
            post("[speech] Rejected invalid speech spans.\n");
            return;
        }
        const fade = Math.min(Math.round(rate * 0.005), Math.floor((end - start) / 2));
        for (let frame = start; frame < end; frame++) {
            let gain = 1;
            if (fade > 0) gain = Math.min(1, (frame - start) / fade, (end - 1 - frame) / fade);
            clip.push(samples[frame] * gain);
        }
        previousEnd = end;
    }
    if (!clip.length) return;

    let track = playback.gettrack(1, "audio");
    try {
        if (track && (track.samplerate !== rate || track.maxsize < clip.length)) {
            track.release();
            track = null;
            playback.removetrack("audio");
        }
        if (!track) {
            const capacity = Math.max(rate * 10, clip.length);
            track = playback.addtrack(capacity, 1, 1, "@samplerate " + rate + " @name audio");
        }
        if (!track) throw new Error("Could not create the MuBu playback track.");
        track.clear();
        const before = track.size;
        for (let start = 0; start < clip.length; start += APPEND_FRAMES) {
            track.append(clip.slice(start, start + APPEND_FRAMES));
        }
        const after = track.size;
        if (after !== clip.length) {
            throw new Error(
                "MuBu write mismatch: expected=" + clip.length +
                " frames, before=" + before + ", after=" + after +
                ", capacity=" + track.maxsize + ", sample_rate=" + track.samplerate +
                ", matrix=" + track.mxrows + "x" + track.mxcols
            );
        }
    } catch (error) {
        if (track) track.clear();
        post("[speech] " + error.message + "\n");
        return;
    } finally {
        if (track) track.release();
    }
    messnamed("startPos", 0);
    messnamed("endPos", clip.length * 1000 / rate);
    ready = true;
    beginQueryTransfer(id, rate, clip);
    messnamed("speech_clip_ready", 1);
}

function beginQueryTransfer(id, rate, samples) {
    queryTask.cancel();
    queryTransfer = { id, rate, samples: Float32Array.from(samples), sent: 0 };
    outlet(1, "query_begin", id, rate, queryTransfer.samples.length);
    queryTask.schedule(0);
}

function query_resend(id) {
    if (!ready || id !== takeId || !playback) return;
    const track = playback.gettrack(1, "audio");
    if (!track) return;
    try {
        const samples = track.getmxcolumn(1);
        if (samples && samples.length) beginQueryTransfer(id, Math.round(track.samplerate), samples);
    } catch (error) {
        post("[speech] Could not resend the current clip: " + error.message + "\n");
    } finally {
        track.release();
    }
}

function sendQuery() {
    const request = queryTransfer;
    if (!request) return;
    for (let i = 0; i < 8 && request.sent < request.samples.length; i++) {
        const chunk = Array.from(request.samples.subarray(request.sent, request.sent + 512));
        request.sent += chunk.length;
        outlet(1, ["query_chunk", request.id, ...chunk]);
    }
    if (request !== queryTransfer) return;
    if (request.sent < request.samples.length) queryTask.schedule(1);
    else {
        queryTransfer = null;
        outlet(1, "query_end", request.id);
    }
}

function write_clip(path) {
    if (!ready || typeof path !== "string") return;
    const track = playback.gettrack(1, "audio");
    if (!track) return;
    try {
        track.write(path);
    } catch (error) {
        post("[speech] Could not save the WAV: " + error.message + "\n");
    } finally {
        track.release();
    }
}

function notifydeleted() {
    exportTask.cancel();
    sendTask.cancel();
    queryTask.cancel();
}
