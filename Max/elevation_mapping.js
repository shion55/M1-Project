// One instance per hand. Inlet 0: elevation; inlet 1: shared controls.
autowatch = 1;
inlets = 2;
outlets = 2;

var pitchOn = 0, pitchRange = 12, pitchInvert = 0;
var periodOn = 0, periodMin = 40, periodMax = 120, periodInvert = 0;
var manualPeriod = 50, durationMs = 100, slowCents = 0;
var target = 0.5, smooth = 0.5, lastTime = 0;
var timer = new Task(tick, this);
function limit(v, lo, hi) {
    v = Number(v);
    return isFinite(v) ? Math.min(hi, Math.max(lo, v)) : lo;
}
function msg_float(v) {
    if (inlet === 0 && isFinite(v)) target = limit((Number(v) + 90) / 180, 0, 1);
}
function msg_int(v) { msg_float(v); }
function pitch_enable(v) { pitchOn = v ? 1 : 0; }
function pitch_range(v) { pitchRange = limit(v, 0, 24); }
function pitch_invert(v) { pitchInvert = v ? 1 : 0; }
function period_enable(v) { periodOn = v ? 1 : 0; }
function period_min(v) { periodMin = limit(v, 10, 1000); }
function period_max(v) { periodMax = limit(v, 10, 1000); }
function period_invert(v) { periodInvert = v ? 1 : 0; }
function manual_period(v) { manualPeriod = limit(v, 1, 1000); }
function duration(v) { durationMs = limit(v, 1, 1000); }
function slow(v) { slowCents = limit(v, -1200, 1200); }
function tick() {
    var now = Date.now(), dt = lastTime ? Math.min(100, now - lastTime) : 33;
    lastTime = now;
    smooth += (target - smooth) * (1 - Math.exp(-dt / 150));
    var p = pitchInvert ? 1 - smooth : smooth;
    var cents = slowCents + (pitchOn ? (p * 2 - 1) * pitchRange * 100 : 0);
    // Distance from horizontal: 0° -> minimum, ±90° -> maximum.
    var distance = Math.min(1, Math.abs(smooth * 2 - 1));
    var q = periodInvert ? 1 - distance : distance;
    var lo = Math.min(periodMin, periodMax), hi = Math.max(periodMin, periodMax);
    var period = periodOn ? lo + q * (hi - lo) : manualPeriod;
    var gain = Math.min(1, Math.sqrt(period / durationMs));
    outlet(0, "resampling", cents);
    outlet(0, "period", period, 0);
    outlet(1, gain);
    timer.schedule(33);
}
function loadbang() { tick(); }
function notifydeleted() { timer.cancel(); }
