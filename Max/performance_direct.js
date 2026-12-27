/* One-shot playback of the last committed Performance take. */
inlets = 1;
outlets = 3; // MuBu player, gain envelope, transport button

var inPerformance = false;
var directSelected = false;
var dspRunning = false;
var holding = false;
var slot = 0;
var duration = 0;
var state = "idle";
var fadeMs = 10;

function available() {
    return inPerformance && directSelected && dspRunning && !holding && slot !== 0;
}
available.local = 1;

function updateButton() {
    outlet(2, "set", state === "playing" ? 1 : 0);
    outlet(2, "active", available() && state !== "stopping" ? 1 : 0);
}
updateButton.local = 1;

function active(value) {
    inPerformance = value === 1;
    if (!inPerformance) fadeOut();
    updateButton();
}

function direct(value) {
    directSelected = value === 1;
    if (!directSelected) fadeOut();
    updateButton();
}

function dsp(value) {
    dspRunning = value === 1;
    if (!dspRunning) resetPlayer();
    updateButton();
}

function hold(value) {
    holding = value === 1;
    if (holding) fadeOut();
    updateButton();
}

function take(index, ms) {
    if ((index !== 1 && index !== 2) || !isFinite(ms) || ms <= 0) return;
    // The recording hold normally finishes the fade before this commit.
    resetPlayer();
    slot = index;
    duration = ms;
    updateButton();
}

function transport(value) {
    if (value === 0) {
        fadeOut();
    } else if (value === 1 && available() && state === "idle") {
        var edge = Math.min(fadeMs, duration / 2);
        state = "playing";
        outlet(0, "bufferindex", slot);
        outlet(1, 1, edge, 1, duration - 2 * edge, 0, edge);
        outlet(0, "play", 1, 0, duration);
    }
    updateButton();
}

function fadeOut() {
    if (state !== "playing") return;
    state = "stopping";
    outlet(1, 0, fadeMs);
}
fadeOut.local = 1;

function envelope_done() {
    if (state === "idle") return;
    state = "idle";
    outlet(0, "play", 0);
    updateButton();
}

function resetPlayer() {
    if (state === "idle") return;
    state = "idle";
    outlet(1, 0);
    outlet(0, "play", 0);
}
resetPlayer.local = 1;
