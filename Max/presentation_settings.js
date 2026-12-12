/* Presentation settings and JSON persistence for the main patch. */
inlets = 1;
outlets = 1;

// [scripting name, previous startup value, minimum, maximum, integer]
var controls = {
    mic_gain_db: ["live.gain~", 0, -70, 6],
    spat_gain_db: ["mc.live.gain~[1]", 0, -70, 6],
    lr_gain_db: ["output_lr_gain", 0, -70, 0],
    output_mode: ["settings_output_mode", 0, 0, 1, true],
    granular_mute: ["settings_granular_mute", 0, 0, 1, true],
    archive_mute: ["settings_archive_mute", 0, 0, 1, true],
    archive_solo: ["settings_archive_solo", 0, 0, 1, true],
    near_duration_ms: ["settings_near_duration_ms", 100, -2147483648, 2147483647, true],
    near_period_ms: ["settings_near_period_ms", 50, -2147483648, 2147483647, true],
    similarity_mode: ["settings_similarity_mode", 1, 0, 4, true],
    similarity_span_ms: ["settings_similarity_span_ms", 200, 40, 2000, true],
    similarity_step_ms: ["settings_similarity_step_ms", 100, 10, 2000, true],
    similarity_count: ["settings_similarity_count", 12, 1, 100, true],
    weight_mfcc: ["settings_weight_mfcc", 1, 0, 5],
    weight_delta_mfcc: ["settings_weight_delta_mfcc", 1, 0, 5],
    weight_centroid: ["settings_weight_centroid", 1, 0, 5],
    weight_flatness: ["settings_weight_flatness", 1, 0, 5],
    weight_flux: ["settings_weight_flux", 1, 0, 5],
    weight_tilt: ["settings_weight_tilt", 1, 0, 5],
    weight_periodicity: ["settings_weight_periodicity", 1, 0, 5],
    archive_period_min_ms: ["settings_archive_period_min_ms", 55, 10, 1000, true],
    archive_period_max_ms: ["settings_archive_period_max_ms", 80, 10, 1000, true],
    archive_duration_min_ms: ["settings_archive_duration_min_ms", 100, 10, 1000, true],
    archive_duration_max_ms: ["settings_archive_duration_max_ms", 160, 10, 1000, true],
    archive_gain: ["settings_archive_gain", 0.15, 0, 0.25],
    archive_overlap_compensation: ["settings_archive_overlap_compensation", 1, 0, 1],
    archive_rank_min: ["settings_archive_rank_min", 1, 1, 100, true],
    archive_rank_max: ["settings_archive_rank_max", 5, 1, 100, true],
    archive_azimuth_offset: ["settings_archive_azimuth_offset", 0, -180, 180],
    archive_elevation: ["settings_archive_elevation", 0, -90, 90],
    query_azimuth_offset: ["settings_query_azimuth_offset", 0, -180, 180],
    similarity_enabled: ["settings_similarity_enabled", 1, 0, 1, true]
};
var keys = Object.keys(controls);
var MAX_BYTES = 65536;
var loadQueue;
var pendingLoad;
var pendingSave;

function status(text) {
    outlet(0, "set", text);
}

function report(error) {
    post("[settings] " + error.message + "\n");
}

function getControl(name) {
    var control = this.patcher.getnamed(name);
    if (!control || !control.valid) throw new Error("Missing control: " + name);
    return control;
}

function filename(name) {
    var path = String(this.patcher.filepath || "").replace(/\\/g, "/");
    var end = path.lastIndexOf("/");
    if (end < 0) throw new Error("Save the main patch before using settings.");
    return path.slice(0, end + 1) + "settings/" + name;
}

function readSettings(name) {
    var file = new File(filename.call(this, name), "read");
    if (!file.isopen) return null;
    try {
        if (file.eof > MAX_BYTES) throw new Error("Settings file is too large.");
        return JSON.parse(file.readstring(file.eof).replace(/^\uFEFF/, ""));
    } finally {
        file.close();
    }
}

function validateControl(key, value) {
    var spec = controls[key];
    if (typeof value !== "number" || !isFinite(value) ||
        value < spec[2] || value > spec[3] || (spec[4] && value !== Math.round(value))) {
        throw new Error("Invalid setting: " + key);
    }
    return value;
}

function load_settings() {
    startLoad.call(this, ["local.json", "default.json"]);
}

function reset_defaults() {
    startLoad.call(this, ["default.json"]);
}

function startLoad(files) {
    if (pendingSave || pendingLoad) return;
    loadQueue = files;
    nextSettings.call(this);
}

function nextSettings() {
    var values, band, name;
    while (loadQueue.length) {
        name = loadQueue.shift();
        try {
            var data = readSettings.call(this, name);
            if (!data) continue;
            if (data.version !== 1 || !data.controls || !data.elevation_band) {
                throw new Error("Invalid settings format.");
            }
            if (!Object.prototype.hasOwnProperty.call(data.controls, "archive_overlap_compensation")) {
                data.controls.archive_overlap_compensation = controls.archive_overlap_compensation[1];
            }
            values = {};
            keys.forEach(function (key) { values[key] = validateControl(key, data.controls[key]); });
            band = data.elevation_band;
            break;
        } catch (error) {
            report(new Error(name + ": " + error.message));
            values = null;
        }
    }
    try {
        if (!values) {
            values = {};
            keys.forEach(function (key) { values[key] = controls[key][1]; });
            name = "built-in defaults";
        }
        var bandController = getControl.call(this, "settings_band_controller");
        pendingLoad = { name: name, values: values };
        if (band) bandController.message("settings_apply", JSON.stringify(band));
        else bandController.message("settings_reset");
    } catch (error) {
        pendingLoad = null;
        report(error);
        status("Settings load failed");
    }
}

// The band owner validates and applies the profile before any other settings change.
function band_applied(ok) {
    var current = pendingLoad;
    if (!current) return;
    pendingLoad = null;
    if (!ok) {
        if (current.name === "built-in defaults") {
            status("Settings load failed");
            return;
        }
        report(new Error(current.name + ": invalid Elevation Band."));
        nextSettings.call(this);
        return;
    }
    var script = this;
    messnamed("m1_similarity_input", "settings_begin");
    try {
        keys.forEach(function (key) {
            var spec = controls[key];
            var control = getControl.call(script, spec[0]);
            control.message(spec[4] ? "int" : "float", current.values[key]);
        });
        status("Loaded " + current.name);
    } catch (error) {
        report(error);
        status("Settings load failed");
    } finally {
        messnamed("m1_similarity_input", "settings_end");
    }
}

function save_settings() {
    if (pendingSave || pendingLoad) return;
    var script = this;
    try {
        var values = {};
        keys.forEach(function (key) {
            var value = getControl.call(script, controls[key][0]).getvalueof();
            if (Array.isArray(value) && value.length === 1) value = value[0];
            values[key] = validateControl(key, value);
        });
        pendingSave = values;
        getControl.call(this, "settings_band_controller").message("settings_snapshot");
    } catch (error) {
        pendingSave = null;
        report(error);
        status("Settings save failed");
    }
}

function band_snapshot(json) {
    var values = pendingSave;
    if (!values) return;
    pendingSave = null;
    try {
        var payload = JSON.stringify({version: 1, controls: values, elevation_band: JSON.parse(json)}, null, 2) + "\n";
        var path = filename.call(this, "local.json");
        var file = new File(path, "write", "TEXT");
        if (!file.isopen) throw new Error("Cannot write settings/local.json.");
        try {
            file.position = 0;
            file.writestring(payload);
            file.eof = file.position;
        } finally {
            file.close();
        }
        status("Saved local.json");
    } catch (error) {
        report(error);
        status("Settings save failed");
    }
}
