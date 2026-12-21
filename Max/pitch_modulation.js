// Shared manual pitch controls for the six current-voice granulators.
autowatch = 1;
inlets = 1;
outlets = 0;

var randomEnabled = 0;
var randomDepth = 0;
var slowEnabled = 0;
var slowDepth = 0;
var slowRate = 0.1;
var phase = 0;
var lastTime = 0;
var timer = new Task(tick, this);

function clamp(value, minimum, maximum) {
    value = Number(value);
    return isFinite(value) ? Math.max(minimum, Math.min(maximum, value)) : minimum;
}
function updateRandom() {
    messnamed("m1_pitch_random", "resamplingvar", randomEnabled ? randomDepth * 100 : 0);
}
function random_enable(value) { randomEnabled = value ? 1 : 0; updateRandom(); }
function random_depth(value) { randomDepth = clamp(value, 0, 12); updateRandom(); }
function slow_enable(value) {
    slowEnabled = value ? 1 : 0;
    if (!slowEnabled) messnamed("m1_pitch_slow_cents", "slow", 0);
}
function slow_depth(value) { slowDepth = clamp(value, 0, 12); }
function slow_rate(value) { slowRate = clamp(value, 0.01, 2); }
function tick() {
    var now = Date.now();
    if (lastTime && slowEnabled) phase += (now - lastTime) * slowRate * 0.002 * Math.PI;
    lastTime = now;
    if (slowEnabled) messnamed("m1_pitch_slow_cents", "slow", Math.sin(phase) * slowDepth * 100);
    timer.schedule(33);
}
function loadbang() { updateRandom(); tick(); }
function notifydeleted() { timer.cancel(); }
