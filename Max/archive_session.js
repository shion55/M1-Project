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
var testMode = false;
var recordedInTest = false;
var testSave = false;
var take = 0;
var pendingWrite = null;
var verifyWriteTask = new Task(verifyWrite, this);
var WRITE_CHECK_INTERVAL_MS = 100;

// ---- Output helpers -------------------------------------------------------
function report(message) { post('[archive] ' + message + '\n'); }
// ---- Files ---------------------------------------------------------------
function patchFolder() {
    var p = this.patcher;
    while (p.parentpatcher) p = p.parentpatcher;
    var path = String(p.filepath || '').replace(/\\/g, '/');
    var slash = path.lastIndexOf('/');
    if (slash < 0) throw new Error('Save the main patch first.');
    return path.substring(0, slash + 1);
}
function scanFiles() {
    var directory = patchFolder.call(this) + 'recordings/';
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

// This PC's TEST preference is independent of OSC consent and shared presets.
function testPreferencePath() {
    return patchFolder.call(this) + 'settings/test_archive.local.json';
}

function loadbang() {
    testSave = false;
    var file;
    try {
        file = new File(testPreferencePath.call(this), 'read');
        if (file.isopen) {
            if (file.eof > 1024) throw new Error('TEST preference is too large.');
            var data = JSON.parse(file.readstring(file.eof));
            if (!data || typeof data.saveToArchive !== 'boolean') {
                throw new Error('Invalid TEST archive preference.');
            }
            testSave = data.saveToArchive;
        }
    } catch (error) {
        report('TEST preference load failed: ' + error.message);
    } finally {
        if (file && file.isopen) file.close();
    }
    messnamed('m1_test_archive_state', 'set', testSave ? 1 : 0);
}

function writeTestPreference() {
    var file = new File(testPreferencePath.call(this), 'write', 'TEXT');
    if (!file.isopen) throw new Error('Cannot write TEST archive preference.');
    try {
        file.position = 0;
        file.writestring(JSON.stringify({ saveToArchive: testSave }) + '\n');
        file.eof = file.position;
    } finally {
        file.close();
    }
}

// Verify a complete RIFF/WAVE with audio data before acknowledging a save.
function checkWave(path) {
    var file = new File(path, 'read');
    if (!file.isopen) return 'WAV was not created';
    try {
        if (file.eof < 12) return 'WAV is incomplete';
        var header = file.readbytes(12);
        if (fourCC(header, 0) !== 'RIFF' || fourCC(header, 8) !== 'WAVE') {
            return 'invalid WAV header';
        }
        var end = uint32LE(header, 4) + 8;
        if (end > file.eof) return 'WAV is incomplete';
        var format = false;
        var audio = false;
        while (file.position + 8 <= end) {
            var chunk = file.readbytes(8);
            var name = fourCC(chunk, 0);
            var size = uint32LE(chunk, 4);
            var next = file.position + size + (size % 2);
            if (next > end) return 'WAV is incomplete';
            if (name === 'fmt ' && size >= 16) format = true;
            if (name === 'data' && size > 0) audio = true;
            if (format && audio) return '';
            file.position = next;
        }
        return 'WAV contains no audio data';
    } finally {
        file.close();
    }
}

function fourCC(bytes, offset) {
    return String.fromCharCode(bytes[offset], bytes[offset + 1], bytes[offset + 2], bytes[offset + 3]);
}

function uint32LE(bytes, offset) {
    return bytes[offset] + 256 * bytes[offset + 1] + 65536 * bytes[offset + 2] + 16777216 * bytes[offset + 3];
}

function verifyWrite() {
    var write = pendingWrite;
    if (!write) return;
    var problem;
    try {
        problem = checkWave(write.path);
    } catch (error) {
        problem = error.message;
    }
    if (problem && Date.now() < write.deadline) {
        verifyWriteTask.schedule(WRITE_CHECK_INTERVAL_MS);
        return;
    }
    pendingWrite = null;
    if (problem) {
        report('Save failed: ' + problem + ' (' + write.path + ')');
    } else {
        if (write.take === take) saved = true;
        report('Saved WAV: ' + write.path);
    }
    if (write.take !== take) saveClip.call(this);
}

function saveClip() {
    if (!experienceOn || !clipReady || recordOn || saved || pendingWrite) return;
    if (recordedInTest ? !(testMode && testSave) : !allowed) return;
    try {
        var path = nextFilename.call(this);
        pendingWrite = { path: path, take: take, deadline: Date.now() + 2000 };
        // Legacy js emits a Max symbol for the path. Keep it on Max patch cords.
        outlet(SAVE, 'writetrack', 'audio', path);
        verifyWriteTask.schedule(WRITE_CHECK_INTERVAL_MS);
    } catch (error) {
        pendingWrite = null;
        report('Save failed: ' + error.message);
    }
}

// ---- Messages from Max ---------------------------------------------------
function consent(value) {
    allowed = Number(value) === 1;
    saveClip.call(this);
}
function testmode(value) {
    testMode = Number(value) === 1;
    saveClip.call(this);
}
function test_archive_save(value) {
    testSave = Number(value) === 1;
    try {
        writeTestPreference.call(this);
    } catch (error) {
        report('TEST preference save failed: ' + error.message);
    }
    saveClip.call(this);
}
function record(value) {
    var on = Number(value) === 1;
    if (on === recordOn) return;
    recordOn = on;
    if (!on) { saveClip.call(this); return; }
    take++;
    // Switching modes cannot grant TEST permission to a take started in OSC.
    recordedInTest = testMode;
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
    take++;
    clipReady = false;
    saved = false;
    allowed = false;
    recordOn = false;
    experienceOn = false;
    recordedInTest = false;
}

function notifydeleted() { verifyWriteTask.cancel(); }
