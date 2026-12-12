// Shared band settings. The first sample is also the center at 360 degrees.
autowatch = 1;
inlets = 1;
outlets = 1; // Settings snapshot and restore acknowledgement

var SAMPLE_DEGREES = 5;
var SAMPLE_COUNT = 360 / SAMPLE_DEGREES;
var settings = {
    width: 12,
    fade: 33,
    far_duration: 25,
    far_period: 60,
    random_height: 35,
    random_points: 6
};
var rangeDefaults = {
    random_grains: 0,
    near_duration_min: 80,
    near_duration_max: 120,
    near_period_min: 40,
    near_period_max: 60,
    far_duration_min: 15,
    far_duration_max: 30,
    far_period_min: 55,
    far_period_max: 80
};
var limits = {
    width: [1, 90],
    fade: [1, 180],
    far_duration: [1, 2000],
    far_period: [1, 2000],
    random_height: [0, 90],
    random_points: [3, 24]
};
for (var rangeName in rangeDefaults) {
    settings[rangeName] = rangeDefaults[rangeName];
    limits[rangeName] = rangeName === "random_grains" ? [0, 1] :
        rangeName.indexOf("_period_") !== -1 ? [1, 1000] : [1, 2000];
}
var enabled = 0;
var editing = 0;
var curve = flatCurve();
var selected = 0;
var defaultProfile = snapshotProfile();

function clamp(value, low, high) {
    return Math.max(low, Math.min(high, value));
}

function flatCurve() {
    var points = [];
    for (var i = 0; i < SAMPLE_COUNT; i++) points.push(0);
    return points;
}

function setControl(name, value) {
    var control = this.patcher.getnamed("band_" + name);
    if (control) control.message("set", value);
}

function syncControls() {
    for (var name in settings) setControl.call(this, name, settings[name]);
    syncPoint.call(this);
}

function syncPoint() {
    setControl.call(this, "point_azimuth", selected * SAMPLE_DEGREES);
    setControl.call(this, "point_elevation", curve[selected]);
}

function loadbang() {
    syncControls.call(this);
    setControl.call(this, "enabled", enabled);
    setControl.call(this, "editing", editing);
    publish();
    publishRanges();
}

function publish() {
    messnamed.apply(this, [
        "m1_band_state", "band_state", enabled, editing, settings.width,
        settings.fade, settings.far_duration, settings.far_period
    ].concat(curve));
}

function publishRanges() {
    messnamed("m1_band_grain_ranges", "grain_ranges", settings.random_grains,
        settings.near_duration_min, settings.near_duration_max,
        settings.near_period_min, settings.near_period_max,
        settings.far_duration_min, settings.far_duration_max,
        settings.far_period_min, settings.far_period_max);
}

function band_enable(value) {
    enabled = Number(value) === 1 ? 1 : 0;
    publish();
}

function band_edit(value) {
    editing = Number(value) === 1 ? 1 : 0;
    publish();
}

function configure(name, value) {
    if (!Object.prototype.hasOwnProperty.call(limits, name) || !isFinite(value)) return;
    var range = limits[name];
    settings[name] = clamp(Number(value), range[0], range[1]);
    if (name === "random_points" || name === "random_grains") settings[name] = Math.round(settings[name]);
    setControl.call(this, name, settings[name]);
    if (Object.prototype.hasOwnProperty.call(rangeDefaults, name)) {
        if (name !== "random_grains") {
            var isMinimum = name.slice(-4) === "_min";
            var partner = name.slice(0, -4) + (isMinimum ? "_max" : "_min");
            if (isMinimum ? settings[name] > settings[partner] : settings[name] < settings[partner]) {
                settings[partner] = settings[name];
                setControl.call(this, partner, settings[partner]);
            }
        }
        publishRanges();
    } else {
        publish();
    }
}

function sampleIndex(angle) {
    return Math.round(clamp(angle, 0, 360) / SAMPLE_DEGREES);
}

function stroke(fromAzimuth, fromElevation, toAzimuth, toElevation) {
    if (!editing || !isFinite(fromAzimuth) || !isFinite(toAzimuth) ||
        !isFinite(fromElevation) || !isFinite(toElevation)) return;
    var start = sampleIndex(fromAzimuth);
    var end = sampleIndex(toAzimuth);
    var steps = Math.abs(end - start);
    var direction = end >= start ? 1 : -1;
    for (var step = 0; step <= steps; step++) {
        var fraction = steps ? step / steps : 1;
        var value = fromElevation + (toElevation - fromElevation) * fraction;
        curve[(start + direction * step) % SAMPLE_COUNT] =
            clamp(Math.round(value * 10) / 10, -90, 90);
    }
    selected = end % SAMPLE_COUNT;
    syncPoint.call(this);
    publish();
}

function point_azimuth(angle) {
    if (!isFinite(angle)) return;
    selected = sampleIndex(angle) % SAMPLE_COUNT;
    syncPoint.call(this);
}

function point_elevation(elevation) {
    if (!isFinite(elevation)) return;
    curve[selected] = clamp(Number(elevation), -90, 90);
    syncPoint.call(this);
    publish();
}

function flat() {
    curve = flatCurve();
    syncPoint.call(this);
    publish();
}

function randomize() {
    var anchors = [];
    var count = settings.random_points;
    var height = settings.random_height;
    var i;
    for (i = 0; i < count; i++) anchors.push((Math.random() * 2 - 1) * height);
    for (i = 0; i < SAMPLE_COUNT; i++) {
        var position = i * count / SAMPLE_COUNT;
        var index = Math.floor(position);
        var fraction = position - index;
        var eased = fraction * fraction * (3 - 2 * fraction);
        curve[i] = anchors[index] + (anchors[(index + 1) % count] - anchors[index]) * eased;
    }
    syncPoint.call(this);
    publish();
}

function save_profile(path) {
    var file = new File(path, "write", "TEXT");
    if (!file.isopen) {
        post("[band] Cannot save the profile.\n");
        return;
    }
    try {
        file.position = 0;
        file.writestring(JSON.stringify(snapshotProfile(), null, 2));
        file.eof = file.position;
    } finally {
        file.close();
    }
}

function load_profile(path) {
    var file = new File(path, "read");
    if (!file.isopen) {
        post("[band] Cannot open the profile.\n");
        return;
    }
    try {
        // A band profile is a small JSON file. Keep the active curve on any error.
        if (file.eof > 32768) throw new Error("Profile is too large.");
        applyProfile.call(this, validateProfile(JSON.parse(file.readstring(file.eof))));
    } catch (error) {
        post("[band] " + error.message + "\n");
    } finally {
        file.close();
    }
}

function snapshotProfile() {
    var values = {};
    for (var name in settings) values[name] = settings[name];
    return {version: 2, curve: curve.slice(), settings: values};
}

function validateProfile(data) {
    if (!data || (data.version !== 1 && data.version !== 2) || !Array.isArray(data.curve) ||
        data.curve.length !== SAMPLE_COUNT ||
        !data.curve.every(function (value) { return typeof value === "number" && isFinite(value); }) ||
        !data.settings) throw new Error("Invalid band profile.");
    var values = {};
    for (var name in limits) {
        var value = data.version === 1 && Object.prototype.hasOwnProperty.call(rangeDefaults, name) ?
            rangeDefaults[name] : data.settings[name];
        if (typeof value !== "number" || !isFinite(value) ||
            value < limits[name][0] || value > limits[name][1] ||
            ((name === "random_points" || name === "random_grains") && value !== Math.round(value))) {
            throw new Error("Invalid parameter: " + name);
        }
        values[name] = value;
    }
    for (name in rangeDefaults) {
        if (name.slice(-4) === "_min" && values[name] > values[name.slice(0, -4) + "_max"]) {
            throw new Error("Invalid parameter: " + name);
        }
    }
    return {
        curve: data.curve.map(function (value) { return clamp(value, -90, 90); }),
        settings: values
    };
}

function applyProfile(profile) {
    curve = profile.curve;
    settings = profile.settings;
    syncControls.call(this);
    publish();
    publishRanges();
}

function settings_snapshot() {
    outlet(0, "band_snapshot", JSON.stringify({enabled: enabled, profile: snapshotProfile()}));
}

function settings_apply(json) {
    try {
        var data = JSON.parse(json);
        if (!data || (data.enabled !== 0 && data.enabled !== 1)) throw new Error("Invalid band enable value.");
        var profile = validateProfile(data.profile);
        enabled = data.enabled;
        setControl.call(this, "enabled", enabled);
        applyProfile.call(this, profile);
    } catch (error) {
        post("[band] " + error.message + "\n");
        outlet(0, "band_applied", 0);
        return;
    }
    outlet(0, "band_applied", 1);
}

function settings_reset() {
    settings_apply.call(this, JSON.stringify({enabled: 0, profile: defaultProfile}));
}
