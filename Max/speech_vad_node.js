const maxApi = require("max-api");
const { spawn } = require("node:child_process");
const path = require("node:path");

const python = process.env.M1_VAD_PYTHON || "python";
let pending = null;

function cancel() {
    const request = pending;
    pending = null;
    if (request?.child) request.child.kill();
}

function fail(request, reason) {
    if (request !== pending) return;
    maxApi.post("[speech] " + reason);
    maxApi.outlet("vad_failed", request.id);
    cancel();
}

maxApi.addHandler("cancel", cancel);

maxApi.addHandler("audio_begin", (id, sampleRate, frames) => {
    cancel();
    if (!Number.isSafeInteger(sampleRate) || sampleRate < 8000 || sampleRate > 384000 ||
        !Number.isSafeInteger(frames) || frames < 1 || frames > 11 * sampleRate) {
        maxApi.outlet("vad_failed", id);
        return;
    }
    pending = { id, sampleRate, frames, count: 0, pcm: Buffer.alloc(frames * 4) };
});

maxApi.addHandler("audio_chunk", (id, ...samples) => {
    const request = pending;
    if (!request || request.id !== id || request.child) return;
    if (request.count + samples.length > request.frames) {
        fail(request, "Audio stream exceeded the expected frame count.");
        return;
    }
    for (const sample of samples) {
        request.pcm.writeFloatLE(Number.isFinite(sample) ? sample : 0, 4 * request.count++);
    }
});

maxApi.addHandler("audio_end", (id) => {
    const request = pending;
    if (!request || request.id !== id || request.child) return;
    if (request.count !== request.frames) {
        fail(request, "Audio stream ended before all frames arrived.");
        return;
    }

    const child = spawn(python, [path.join(__dirname, "speech_vad.py"), String(request.sampleRate)], {
        windowsHide: true,
        stdio: ["pipe", "pipe", "pipe"],
        timeout: 25000,
    });
    request.child = child;
    let output = "";
    let errorOutput = "";
    child.stdout.setEncoding("utf8").on("data", (data) => { output += data; });
    child.stderr.setEncoding("utf8").on("data", (data) => { errorOutput += data; });
    child.on("error", (error) => fail(request, error.message));
    child.stdin.on("error", () => {}); // The exit handler reports Python import and startup failures.
    child.on("close", (code, signal) => {
        if (request !== pending) return;
        if (code !== 0) {
            fail(request, errorOutput.trim() || "VAD process ended: " + (signal || code));
            return;
        }
        try {
            const spans = JSON.parse(output);
            if (!Array.isArray(spans) || spans.some((span) => !Array.isArray(span) ||
                span.length !== 2 || !span.every(Number.isSafeInteger) ||
                span[0] < 0 || span[1] <= span[0] || span[1] > request.frames)) {
                throw new Error("Unexpected speech spans from Python.");
            }
            pending = null;
            if (spans.length) maxApi.outlet("vad_result", id, ...spans.flat());
            else maxApi.outlet("vad_empty", id);
        } catch (error) {
            fail(request, error.message);
        }
    });
    child.stdin.end(request.pcm);
    request.pcm = null;
});
