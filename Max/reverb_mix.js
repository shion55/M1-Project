// Translate a 0..1 wet mix into the six low-level Spat reverb sends.
autowatch = 1;
inlets = 1;
outlets = 1;
function msg_float(value) {
    var mix = Math.max(0, Math.min(1, Number(value) || 0));
    var db = 20 * Math.log(Math.max(0.000001, mix)) / Math.LN10;
    for (var source = 1; source <= 6; source++)
        outlet(0, "/source/" + source + "/reverb/gain", db);
}
function msg_int(value) { msg_float(value); }
