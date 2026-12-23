/* Performance-only take, arm and live-grain state. No disk writes. */
autowatch = 1;
inlets = 1;
outlets = 5; // MuBu, recorder, granular, recording lamp, manual toggle reset

var selectedMode = 0;
var armAngle = -90, armValid = 0, bodyActive = 0;
var startAngle = 80, stopAngle = 5, armEnabled = 1, armHeld = 0;
var manualHeld = 0, recording = 0, playEnabled = 1, followLive = 1;
var takeCount = 0, startedAt = 0, lastLength = 0, manualPosition = 0;
var maxDurationMs = 60000, readBehindMs = 250;
var beginTask = new Task(beginWrite, this);
var playTask = new Task(beginPlay, this);
var positionTask = new Task(updateLivePosition, this);
positionTask.interval = 50;

function loadbang() {
    outlet(1, 'record', 0);
    outlet(2, 'play', 0);
    outlet(3, 0);
}
function mode(value) {
    var next = Number(value) === 2 ? 1 : 0;
    if (!next) {
        if (recording) stopWrite();
        armHeld = 0;
        manualHeld = 0;
        outlet(4, 0);
        outlet(2, 'play', 0);
    }
    selectedMode = next;
    evaluate();
    if (next && takeCount && playEnabled && !recording) outlet(2, 'play', 1);
}
function angle(value) { armAngle = Number(value); evaluate(); }
function valid(value) { armValid = Number(value) ? 1 : 0; evaluate(); }
function active(value) { bodyActive = Number(value) ? 1 : 0; evaluate(); }
function start_angle(value) {
    startAngle = Math.max(10, Math.min(90, Number(value)));
    if (stopAngle >= startAngle) stopAngle = startAngle - 5;
    evaluate();
}
function stop_angle(value) {
    stopAngle = Math.max(-10, Math.min(startAngle - 5, Number(value)));
    evaluate();
}
function arm_enable(value) { armEnabled = Number(value) ? 1 : 0; evaluate(); }
function manual(value) { manualHeld = Number(value) ? 1 : 0; evaluate(); }
function play_enable(value) {
    playEnabled = Number(value) ? 1 : 0;
    if (!playEnabled || !selectedMode) outlet(2, 'play', 0);
    else if (takeCount && (!recording || Date.now() - startedAt >= readBehindMs)) outlet(2, 'play', 1);
}
function follow_live(value) { followLive = Number(value) ? 1 : 0; }
function position(value) {
    manualPosition = Math.max(0, Number(value));
    if (!recording || !followLive) outlet(2, 'position', manualPosition);
}
function evaluate() {
    if (!selectedMode || !armValid || !bodyActive || !armEnabled) armHeld = 0;
    else if (!armHeld && armAngle >= startAngle) armHeld = 1;
    else if (armHeld && armAngle <= stopAngle) armHeld = 0;
    var wanted = selectedMode && (manualHeld || (armEnabled && armHeld));
    if (wanted && !recording) startWrite();
    else if (!wanted && recording) stopWrite();
}
function startWrite() {
    recording = 1;
    takeCount += 1;
    startedAt = Date.now();
    lastLength = 0;
    outlet(2, 'play', 0);
    outlet(0, 'numbuffers', takeCount);
    outlet(1, 'bufferindex', takeCount);
    outlet(2, 'bufferindex', takeCount);
    outlet(3, 1);
    beginTask.cancel();
    playTask.cancel();
    positionTask.cancel();
    beginTask.schedule(30);
}
function beginWrite() {
    if (!recording || !selectedMode) return;
    outlet(1, 'record', 1);
    positionTask.repeat();
    playTask.schedule(readBehindMs);
}
function beginPlay() {
    if (selectedMode && takeCount && playEnabled) {
        outlet(2, 'position', 0);
        outlet(2, 'play', 1);
    }
}
function updateLivePosition() {
    if (!recording || !selectedMode) return;
    var elapsed = Date.now() - startedAt;
    if (elapsed >= maxDurationMs) { stopWrite(); return; }
    lastLength = elapsed;
    if (followLive) outlet(2, 'position', Math.max(0, elapsed - readBehindMs));
}
function stopWrite() {
    recording = 0;
    beginTask.cancel();
    playTask.cancel();
    positionTask.cancel();
    outlet(1, 'record', 0);
    outlet(3, 0);
    lastLength = Math.max(lastLength, Date.now() - startedAt);
    if (selectedMode && playEnabled && takeCount && lastLength > readBehindMs) {
        outlet(2, 'position', Math.max(0, lastLength - readBehindMs));
        outlet(2, 'play', 1);
    } else outlet(2, 'play', 0);
}
