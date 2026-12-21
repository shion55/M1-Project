// Fade the spatial output, then clear Spat's delay lines between takes.
autowatch = 1;
inlets = 1;
outlets = 2;
var active = 0, recording = 0, pending = 0;
var clearTask = new Task(clearTail, this);
function silence() {
    clearTask.cancel();
    pending = 1;
    outlet(0, 0, 500);
    clearTask.schedule(550);
}
function clearTail() {
    pending = 0;
    outlet(1, "/dsp/clear");
    if (active && !recording) outlet(0, 1, 300);
}
function experience(value) {
    active = value ? 1 : 0;
    if (!active) silence();
    else if (!recording && !pending) outlet(0, 1, 300);
}
function record(value) {
    recording = value ? 1 : 0;
    if (recording) silence();
    else if (active && !pending) outlet(0, 1, 300);
}
function loadbang() { outlet(0, 1, 0); }
function notifydeleted() { clearTask.cancel(); }
