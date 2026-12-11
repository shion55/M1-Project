// 同意済み発話の保存。検索用の読込は archive_similarity_node.js が担当する。
autowatch = 1;
inlets = 1;
outlets = 1;

var SAVE = 0;
var allowed = false;
var recordOn = false;
var experienceOn = false;
var saved = false;
var clipReady = false;

// ---- Output helpers -------------------------------------------------------
function report(message) { post('[archive] ' + message + '\n'); }
// ---- Files ---------------------------------------------------------------
function recordingsFolder() {
    var p = this.patcher;
    while (p.parentpatcher) p = p.parentpatcher;
    var path = String(p.filepath || '').replace(/\\/g, '/');
    var slash = path.lastIndexOf('/');
    if (slash < 0) throw new Error('Save the main patch first.');
    return path.substring(0, slash + 1) + 'recordings/';
}
function scanFiles() {
    var directory = recordingsFolder.call(this);
    var folder = new Folder(directory);
    var nextNumber = 1;
    try {
        while (!folder.end) {
            var name = String(folder.filename || '');
            var match = /^speech_(\d+)\.wav$/i.exec(name);
            if (match) {
                nextNumber = Math.max(nextNumber, Number(match[1]) + 1);
            }
            folder.next();
        }
    } finally { folder.close(); }
    return { directory: directory, nextNumber: nextNumber };
}
function nextFilename() {
    var scan = scanFiles.call(this);
    var number = String(scan.nextNumber);
    while (number.length < 4) number = '0' + number;
    return scan.directory + 'speech_' + number + '.wav';
}

function saveClip() {
    if (!allowed || !experienceOn || !clipReady || recordOn || saved) return;
    try {
        var path = nextFilename.call(this);
        saved = true;
        outlet(SAVE, 'write_clip', path);
        report('Speech clip write requested: ' + path);
    } catch (error) { report('save failed: ' + error.message); }
}

// ---- Messages from Max ---------------------------------------------------
function consent(value) {
    allowed = Number(value) === 1;
    saveClip.call(this);
}
function record(value) {
    var on = Number(value) === 1;
    if (on === recordOn) return;
    recordOn = on;
    if (!on) { saveClip.call(this); return; }
    clipReady = false;
    saved = false;
}
function speech_ready(value) {
    clipReady = Number(value) === 1;
    saveClip.call(this);
}
function experience(value) {
    var on = Number(value) === 1;
    if (on === experienceOn) return;
    experienceOn = on;
    if (on) {
        saveClip.call(this);
    } else {
        reset();
    }
}
function reset() {
    clipReady = false;
    saved = false;
    allowed = false;
    recordOn = false;
    experienceOn = false;
}
