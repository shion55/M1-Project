/* Explicit take control for the two MuBu buffers in p recording. */
inlets = 1;
outlets = 6; // recorder, track, committed take, status, playback hold, record button

var active = false;
var dspRunning = false;
var state = "idle";
var currentSlot = 0;
var pendingSlot = 0;
var pendingDuration = 0;
var discard = false;
var capacityMs = 60000; // Matches @maxsize on the recorder and track.
var rate = 48000;
var vector = 64;
var measureTask = new Task(measureTake, this);
var commitTask = new Task(commitTake, this);

function mode(value) { active = value === 2; }
function samplerate(value) { if (value > 0) rate = value; }
function vectorsize(value) { if (value > 0) vector = value; }

function dsp(value) {
    dspRunning = value === 1;
    if (!dspRunning && state === "recording") finish(true);
}

function record(value) {
    if (arguments.length !== 1) return;
    if (value === 0 && state === "recording") finish(false);
    if (value !== 1) return;
    if (state !== "idle") {
        outlet(5, "set", state === "recording" ? 1 : 0);
        return;
    }
    if (!active || !dspRunning) {
        outlet(5, "set", 0);
        outlet(3, "set", active ? "Turn DSP on" : "Select Performance mode");
        return;
    }

    pendingSlot = currentSlot === 1 ? 2 : 1;
    discard = false;
    state = "recording";
    outlet(5, "set", 1);
    outlet(3, "set", "Recording");
    outlet(1, "bufferindex", pendingSlot);
    outlet(0, "bufferindex", pendingSlot);
    outlet(1, "clear");
    outlet(0, "record", 1);
}

function finish(cancel) {
    discard = cancel;
    state = "finishing";
    outlet(5, "set", 0);
    outlet(3, "set", "Finalizing");
    outlet(0, "record", 0);
    // Wait for the last signal vector before querying the written track.
    measureTask.schedule(Math.max(5, 2000 * vector / rate));
}
finish.local = 1;

function measureTake() {
    state = "measuring";
    outlet(1, "getduration");
}
measureTake.local = 1;

function duration(ms) {
    if (state !== "measuring") return;
    if (discard || !isFinite(ms) || ms <= 0 || ms >= capacityMs - 0.1) {
        state = "idle";
        var message = "Empty take";
        if (ms >= capacityMs - 0.1) message = "Take too long (60 s limit)";
        else if (discard) message = "Recording interrupted";
        outlet(3, "set", message);
        return;
    }

    pendingDuration = ms;
    state = "switching";
    outlet(4, 1);
    // Let the granular output's existing 25 ms fade reach zero first.
    commitTask.schedule(Math.max(35, 25 + 2000 * vector / rate));
}

function commitTake() {
    currentSlot = pendingSlot;
    outlet(2, currentSlot, pendingDuration);
    outlet(4, 0);
    state = "idle";
    outlet(3, "set", "Take ready  " + (pendingDuration / 1000).toFixed(2) + " s");
}
commitTake.local = 1;
