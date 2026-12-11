// Inlet 0: shared settings and band profile. Inlets 1 and 2: this hand's angles.
autowatch = 1;
inlets = 3;
outlets = 3; // MuBu パラメータ、位置上限用の最長グレイン、帯の外側への補間値

var nearDuration = 100;
var nearPeriod = 50;
var farDuration = 25;
var farPeriod = 60;
var halfWidth = 12;
var fadeWidth = 33;
var enabled = false;
var randomGrains = false;
var ranges = [];
var curve = [];
var azimuth = 0;
var elevation = 0;
var lastSettings = {};
var lastLongest;
var lastMix;

function duration(value) {
    if (!isFinite(value)) return;
    nearDuration = Number(value);
    update();
}

function period(value) {
    if (!isFinite(value)) return;
    nearPeriod = Number(value);
    update();
}

function msg_int(value) {
    msg_float(value);
}

function msg_float(value) {
    if (!isFinite(value)) return;
    if (inlet === 1) azimuth = value;
    else if (inlet === 2) elevation = value;
    else return;
    update();
}

function band_state(on, editing, width, fade, durationFar, periodFar) {
    enabled = on !== 0;
    halfWidth = width;
    fadeWidth = fade;
    farDuration = durationFar;
    farPeriod = periodFar;
    curve = arrayfromargs(arguments).slice(6);
    update();
}

function grain_ranges(on) {
    var values = arrayfromargs(arguments).slice(1);
    if (values.length !== 8) return;
    randomGrains = on === 1;
    ranges = values;
    update();
}

function update() {
    var nextDuration = nearDuration;
    var nextPeriod = nearPeriod;
    var durationVariation = 0;
    var periodVariation = 0;
    var longest = nextDuration;
    var mix = 0;
    if (enabled && curve.length) {
        var wrapped = (azimuth % 360 + 360) % 360;
        var position = wrapped * curve.length / 360;
        var index = Math.floor(position);
        var center = curve[index] + (curve[(index + 1) % curve.length] - curve[index]) * (position - index);
        var distance = Math.abs(elevation - center);
        var outside = Math.max(0, Math.min(1, (distance - halfWidth) / fadeWidth));
        mix = outside * outside * (3 - 2 * outside);
        if (randomGrains && ranges.length) {
            var durationMin = interpolate(ranges[0], ranges[4], mix);
            var durationMax = interpolate(ranges[1], ranges[5], mix);
            var periodMin = interpolate(ranges[2], ranges[6], mix);
            var periodMax = interpolate(ranges[3], ranges[7], mix);
            // MuBu adds a signed random factor times the absolute variation to each grain.
            nextDuration = (durationMin + durationMax) / 2;
            durationVariation = (durationMax - durationMin) / 2;
            nextPeriod = (periodMin + periodMax) / 2;
            periodVariation = (periodMax - periodMin) / 2;
            longest = durationMax;
        } else {
            nextDuration = Math.max(1, Math.round(interpolate(nearDuration, farDuration, mix) * 10) / 10);
            nextPeriod = Math.max(1, Math.round(interpolate(nearPeriod, farPeriod, mix) * 10) / 10);
            longest = nextDuration;
        }
    }
    if (longest !== lastLongest) {
        lastLongest = longest;
        outlet(1, longest);
    }
    sendSetting("duration", nextDuration);
    sendSetting("period", nextPeriod);
    sendSetting("durationvar", durationVariation);
    sendSetting("periodvar", periodVariation);
    if (mix !== lastMix) {
        lastMix = mix;
        outlet(2, mix);
    }
}

function sendSetting(name, value) {
    if (lastSettings[name] === value) return;
    lastSettings[name] = value;
    outlet(0, name, value, 0);
}

function interpolate(near, far, mix) {
    return near + (far - near) * mix;
}
