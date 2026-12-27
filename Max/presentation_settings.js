/* Self voice presentation settings. Max JS v8. */
inlets = 1;
outlets = 1;
var controls = {
    mic_gain_db: ["live.gain~", 0, -70, 6],
    spat_gain_db: ["mc.live.gain~[1]", 0, -70, 6],
    lr_gain_db: ["output_lr_gain", 0, -70, 0],
    output_mode: ["settings_output_mode", 0, 0, 1, true],
    granular_mute: ["interaction_ui_settings_granular_mute", 0, 0, 1, true],
    near_duration_ms: ["interaction_ui_settings_near_duration_ms", 100, 1, 1000, true],
    near_period_ms: ["interaction_ui_settings_near_period_ms", 50, 1, 1000, true],
    random_pitch_enable: ["interaction_ui_settings_random_pitch_enable", 0, 0, 1, true],
    random_pitch_semitones: ["interaction_ui_settings_random_pitch_semitones", 2, 0, 12],
    position_var_ms: ["interaction_ui_settings_position_var_ms", 0, 0, 500],
    slow_pitch_enable: ["interaction_ui_settings_slow_pitch_enable", 0, 0, 1, true],
    slow_pitch_semitones: ["interaction_ui_settings_slow_pitch_semitones", 2, 0, 12],
    slow_pitch_hz: ["interaction_ui_settings_slow_pitch_hz", 0.1, 0.01, 2],
    reverb_enable: ["settings_reverb_enable", 0, 0, 1, true],
    reverb_amount: ["settings_reverb_amount", 0.3, 0, 1],
    reverb_time_s: ["settings_reverb_time_s", 3, 0.1, 12],
    elev_pitch_enable: ["interaction_ui_settings_elev_pitch_enable", 0, 0, 1, true],
    elev_pitch_range: ["interaction_ui_settings_elev_pitch_range", 12, 0, 24],
    elev_pitch_invert: ["interaction_ui_settings_elev_pitch_invert", 0, 0, 1, true],
    elev_period_enable: ["interaction_ui_settings_elev_period_enable", 0, 0, 1, true],
    elev_period_min: ["interaction_ui_settings_elev_period_min", 40, 10, 1000],
    elev_period_max: ["interaction_ui_settings_elev_period_max", 120, 10, 1000],
    elev_period_invert: ["interaction_ui_settings_elev_period_invert", 0, 0, 1, true],
    performance_grain_duration_ms: ["performance_ui_performance-grain-duration", 100, 10, 1000],
    performance_grain_period_ms: ["performance_ui_performance-grain-period", 50, 10, 1000],
    performance_grain_pitch_cents: ["performance_ui_performance-grain-pitch", 0, -2400, 2400],
    performance_grain_random_cents: ["performance_ui_performance-grain-random", 0, 0, 1200],
    performance_grain_position_var_ms: ["performance_ui_performance-grain-position-var", 0, 0, 500],
    performance_grain_source: ["performance_ui_performance-grain-source", 0, 0, 1, true],
    performance_playback_mode: ["performance_ui_playback-mode", 0, 0, 1, true],
    performance_fx_bypass: ["performance_fx_bypass", 0, 0, 1, true],
    performance_fx_filter_enabled: ["performance_fx_filter_enabled", 0, 0, 1, true],
    performance_fx_filter_type: ["performance_fx_filter_type", 0, 0, 2, true],
    performance_fx_filter_cutoff_hz: ["performance_fx_filter_cutoff_hz", 2500, 20, 18000],
    performance_fx_filter_resonance: ["performance_fx_filter_resonance", 0.707, 0.5, 8],
    performance_fx_resonator_enabled: ["performance_fx_resonator_enabled", 0, 0, 1, true],
    performance_fx_resonator_frequency_hz: ["performance_fx_resonator_frequency_hz", 440, 20, 10000],
    performance_fx_resonator_decay_s: ["performance_fx_resonator_decay_s", 0.4, 0.02, 4],
    performance_fx_resonator_strength: ["performance_fx_resonator_strength", 0.35, 0, 1],
    performance_fx_chorus_enabled: ["performance_fx_chorus_enabled", 0, 0, 1, true],
    performance_fx_chorus_mix_amount: ["performance_fx_chorus_mix_amount", 0.3, 0, 1],
    performance_fx_chorus_rate_hz: ["performance_fx_chorus_rate_hz", 0.35, 0.05, 5],
    performance_fx_chorus_depth_ms: ["performance_fx_chorus_depth_ms", 4, 0, 10],
    performance_fx_ring_enabled: ["performance_fx_ring_enabled", 0, 0, 1, true],
    performance_fx_ring_mix_amount: ["performance_fx_ring_mix_amount", 0.25, 0, 1],
    performance_fx_ring_frequency_hz: ["performance_fx_ring_frequency_hz", 80, 0.1, 5000],
    performance_fx_delay_enabled: ["performance_fx_delay_enabled", 0, 0, 1, true],
    performance_fx_delay_mix_amount: ["performance_fx_delay_mix_amount", 0.25, 0, 1],
    performance_fx_delay_time_ms: ["performance_fx_delay_time_ms", 280, 5, 2000],
    performance_fx_delay_feedback: ["performance_fx_delay_feedback", 0.32, 0, 0.8],
    performance_fx_reverb_enabled: ["performance_fx_reverb_enabled", 0, 0, 1, true],
    performance_fx_reverb_mix_amount: ["performance_fx_reverb_mix_amount", 0.25, 0, 1],
    performance_fx_reverb_decay_s: ["performance_fx_reverb_decay_s", 1.4, 0.15, 8],
    performance_fx_reverb_damping: ["performance_fx_reverb_damping", 0.45, 0, 1]
};
// The two rack instances share parameter definitions and keep separate values.
Object.keys(controls).forEach(function (key) {
    if (key.indexOf("performance_fx_") !== 0) return;
    var spec = controls[key].slice();
    spec[0] = key.replace(/^performance_/, "interaction_");
    controls[spec[0]] = spec;
});
var keys = Object.keys(controls);
function status(message) { outlet(0, "set", message); }
function report(error) { post("[settings] " + error.message + "\n"); }
function getControl(name) {
    var patcher = this.patcher;
    var rack = /^(performance|interaction)_fx_/.exec(name);
    if (rack) {
        patcher = patcher.getnamed("mode_" + rack[1]).subpatcher()
            .getnamed("voice_fx").subpatcher();
        name = name.replace(/^interaction_/, "performance_");
    }
    var control = patcher.getnamed(name);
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
