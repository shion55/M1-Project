/* Self voice presentation settings. Max JS v8. */
inlets = 1;
outlets = 1;
var controls = {
    mic_gain_db: ["live.gain~", 0, -70, 6],
    spat_gain_db: ["mc.live.gain~[1]", 0, -70, 6],
    lr_gain_db: ["output_lr_gain", 0, -70, 0],
    output_mode: ["settings_output_mode", 0, 0, 1, true],
    granular_mute: ["settings_granular_mute", 0, 0, 1, true],
    near_duration_ms: ["settings_near_duration_ms", 100, 1, 1000, true],
    near_period_ms: ["settings_near_period_ms", 50, 1, 1000, true],
    random_pitch_enable: ["settings_random_pitch_enable", 0, 0, 1, true],
    random_pitch_semitones: ["settings_random_pitch_semitones", 2, 0, 12],
    slow_pitch_enable: ["settings_slow_pitch_enable", 0, 0, 1, true],
    slow_pitch_semitones: ["settings_slow_pitch_semitones", 2, 0, 12],
    slow_pitch_hz: ["settings_slow_pitch_hz", 0.1, 0.01, 2],
    reverb_enable: ["settings_reverb_enable", 0, 0, 1, true],
    reverb_amount: ["settings_reverb_amount", 0.3, 0, 1],
    reverb_time_s: ["settings_reverb_time_s", 3, 0.1, 12],
    elev_pitch_enable: ["settings_elev_pitch_enable", 0, 0, 1, true],
    elev_pitch_range: ["settings_elev_pitch_range", 12, 0, 24],
    elev_pitch_invert: ["settings_elev_pitch_invert", 0, 0, 1, true],
    elev_period_enable: ["settings_elev_period_enable", 0, 0, 1, true],
    elev_period_min: ["settings_elev_period_min", 40, 10, 1000],
    elev_period_max: ["settings_elev_period_max", 120, 10, 1000],
    elev_period_invert: ["settings_elev_period_invert", 0, 0, 1, true],
    performance_record_source: ["performance-record-source", 0, 0, 2, true],
    performance_voice_enable: ["performance-voice-enable", 1, 0, 1, true],
    performance_vad_threshold_db: ["performance-vad-threshold", -35, -90, 0],
    performance_vad_silence_ms: ["performance-vad-silence", 700, 20, 5000],
    performance_preroll_ms: ["performance-preroll", 150, 0, 500],
    performance_start_angle: ["performance-start-angle", 80, 10, 90],
    performance_stop_angle: ["performance-stop-angle", 5, -10, 80],
    performance_grain_duration_ms: ["performance-grain-duration", 100, 10, 1000],
    performance_grain_period_ms: ["performance-grain-period", 50, 10, 1000],
    performance_grain_pitch_cents: ["performance-grain-pitch", 0, -2400, 2400],
    performance_grain_random_cents: ["performance-grain-random", 0, 0, 1200],
    performance_grain_source: ["performance-grain-source", 0, 0, 1, true]
};
var keys = Object.keys(controls);
function status(message) { outlet(0, "set", message); }
function report(error) { post("[settings] " + error.message + "\n"); }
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
function readFile(name) {
    var file = new File(filename.call(this, name), "read");
    if (!file.isopen) return null;
    try {
        if (file.eof > 65536) throw new Error(name + " is too large.");
        return file.readstring(file.eof).replace(/^\uFEFF/, "");
    } finally { file.close(); }
}
function writeFile(name, content) {
    var file = new File(filename.call(this, name), "write", "TEXT");
    if (!file.isopen) throw new Error("Cannot write " + name);
    try {
        file.position = 0;
        file.writestring(content);
        file.eof = file.position;
    } finally { file.close(); }
}
function validate(key, value) {
    var spec = controls[key];
    if (typeof value !== "number" || !isFinite(value) || value < spec[2] ||
        value > spec[3] || (spec[4] && value !== Math.round(value)))
        throw new Error("Invalid setting: " + key);
    return value;
}
function apply(values, source) {
    var script = this;
    keys.forEach(function (key) {
        if (values[key] === undefined) values[key] = controls[key][1];
        validate(key, values[key]);
    });
    keys.forEach(function (key) {
        var spec = controls[key];
        getControl.call(script, spec[0]).message(spec[4] ? "int" : "float", values[key]);
    });
    status("Loaded " + source);
}
function load_settings() { loadFrom.call(this, ["local.json", "default.json"]); }
function reset_defaults() { loadFrom.call(this, ["default.json"]); }
function loadFrom(names) {
    for (var i = 0; i < names.length; i++) {
        try {
            var raw = readFile.call(this, names[i]);
            if (raw === null) continue;
            var data = JSON.parse(raw);
            if ((data.version !== 1 && data.version !== 2) || !data.controls)
                throw new Error("Invalid settings format.");
            apply.call(this, data.controls, names[i]);
            return;
        } catch (error) { report(new Error(names[i] + ": " + error.message)); }
    }
    var defaults = {};
    keys.forEach(function (key) { defaults[key] = controls[key][1]; });
    try { apply.call(this, defaults, "built-in defaults"); }
    catch (error) { report(error); status("Settings load failed"); }
}
function save_settings() {
    try {
        var script = this, values = {};
        keys.forEach(function (key) {
            var value = getControl.call(script, controls[key][0]).getvalueof();
            if (Array.isArray(value) && value.length === 1) value = value[0];
            values[key] = validate(key, value);
        });
        var old = readFile.call(this, "local.json");
        var backup = readFile.call(this, "local.backup.json");
        if (old !== null && backup === null) writeFile.call(this, "local.backup.json", old);
        writeFile.call(this, "local.json", JSON.stringify({version: 2, controls: values}, null, 2) + "\n");
        status("Saved local.json");
    } catch (error) { report(error); status("Settings save failed"); }
}
