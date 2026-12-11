/* Presentation 用の波形・候補一覧・散布図。各 jsui は引数で表示内容を選ぶ。 */
inlets = 1;
outlets = 1;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var kind = jsarguments[1];
var background = [0.12, 0.15, 0.20, 1];
var text = [0.92, 0.94, 0.97, 1];
var muted = [0.65, 0.71, 0.79, 1];
var blue = [0.35, 0.72, 1, 1];
var purple = [0.77, 0.61, 1, 1];
var green = [0.37, 0.91, 0.72, 1];
var amber = [1, 0.78, 0.42, 1];
var pointsList = [];
var wave = [];
var ranks = [];
var activeList = [];
var queryActive = false;
var preview = -1;
var queryPoint = null;
var fraction = 0;
var domain = 6000;
var page = 0;
var pointer = null;

function size() {
    return mgraphics.size;
}

function color(rgb) { mgraphics.set_source_rgba(rgb[0], rgb[1], rgb[2], rgb[3]); }

function rectangle(x, y, w, h, rgb) {
    color(rgb);
    mgraphics.rectangle(x, y, w, h);
    mgraphics.fill();
}

function label(value, x, y, rgb, fontSize) {
    color(rgb);
    mgraphics.select_font_face('Arial');
    mgraphics.set_font_size(fontSize || 12);
    mgraphics.move_to(x, y);
    mgraphics.show_text(String(value));
}

function circle(x, y, radius, rgb, ring) {
    color(rgb);
    mgraphics.ellipse(x - radius, y - radius, radius * 2, radius * 2);
    if (ring) {
        mgraphics.set_line_width(1.5);
        mgraphics.stroke();
    } else {
        mgraphics.fill();
    }
}

function redraw() { mgraphics.redraw(); }

function paint() {
    var a = size(), w = a[0], h = a[1];
    rectangle(0, 0, w, h, background);
    if (kind === 'wave') drawWave(w, h);
    if (kind === 'ranks') drawRanks(w, h);
    if (kind === 'plot') drawPlot(w, h);
}

function drawWave(w, h) {
    rectangle(8, h / 2, w - 16, 1, [0.32, 0.38, 0.46, 1]);
    if (!wave.length) {
        label('Query の波形', 15, 22, muted);
        return;
    }
    color(blue);
    mgraphics.set_line_width(1);
    for (var i = 0; i < wave.length; i += 2) {
        var x = 8 + (w - 16) * i / (wave.length - 2 || 1);
        mgraphics.move_to(x, h / 2 - Math.min(1, wave[i + 1]) * h * 0.43);
        mgraphics.line_to(x, h / 2 - Math.max(-1, wave[i]) * h * 0.43);
    }
    mgraphics.stroke();
    rectangle(8 + (w - 16) * fraction, 4, 2, h - 8, queryActive ? amber : blue);
}

function pageSize(h) { return Math.max(1, Math.floor((h - 47) / 23)); }

function fit(value, width) {
    var name = String(value);
    mgraphics.select_font_face('Arial');
    mgraphics.set_font_size(12);
    if (mgraphics.text_measure(name)[0] <= width) return name;
    while (name.length > 1 && mgraphics.text_measure('…' + name)[0] > width) name = name.slice(1);
    return '…' + name;
}

function drawRanks(w, h) {
    var limit = pageSize(h);
    var pages = Math.max(1, Math.ceil(ranks.length / limit));
    page = Math.min(page, pages - 1);
    label('#', 10, 17, muted);
    label('類似度', 35, 17, muted);
    label('開始 ms', 102, 17, muted);
    label('ファイル', 174, 17, muted);
    if (!ranks.length) label('Query と Corpus の照合結果がここに表示されます', 10, 45, muted);
    for (var i = 0; i < limit && page * limit + i < ranks.length; i++) {
        var index = page * limit + i;
        var item = ranks[index], y = 23 + i * 23;
        var playing = item.id === preview || activeList.some(function (point) { return point.id === item.id; });
        rectangle(0, y, w, 22, playing ? [0.30, 0.25, 0.19, 1] : [0.17, 0.21, 0.27, 1]);
        label(index + 1, 10, y + 15, playing ? amber : purple);
        label(item.score, 35, y + 15, text);
        label(item.local, 102, y + 15, text);
        label(fit(item.name, w - 185), 174, y + 15, text);
    }
    label('‹ 前', 10, h - 8, page > 0 ? blue : muted);
    label((page + 1) + ' / ' + pages, 66, h - 8, text);
    label('次 ›', 119, h - 8, page < pages - 1 ? blue : muted);
}

function plotArea(w, h) { return [44, 29, w - 63, h - 76]; }
function screenPoint(p, area) {
    return [area[0] + p.x * area[2], area[1] + (1 - p.y) * area[3]];
}

function plotDot(p, area, radius, rgb, ring) {
    var a = screenPoint(p, area);
    circle(a[0], a[1], radius, rgb, ring);
}

function drawPlot(w, h) {
    var a = plotArea(w, h);
    for (var i = 0; i <= 4; i++) {
        var x = a[0] + i * a[2] / 4, y = a[1] + i * a[3] / 4;
        rectangle(x, a[1], 1, a[3], [0.23, 0.29, 0.36, 1]);
        rectangle(a[0], y, a[2], 1, [0.23, 0.29, 0.36, 1]);
        if (i % 2 === 0) {
            label(Math.round(domain * i / 4), x - (i ? 18 : 4), h - 29, muted, 10);
            label((1 - i / 4).toFixed(1), 13, y + 3, muted, 10);
        }
    }
    label('周期性', 10, 17, muted);
    label('スペクトル重心 (Hz)', w * 0.35, h - 9, muted);
    color([0.54, 0.65, 0.77, 0.52]);
    pointsList.forEach(function (p) {
        mgraphics.rectangle(a[0] + p.x * a[2] - 1, a[1] + (1 - p.y) * a[3] - 1, 2, 2);
    });
    mgraphics.fill();
    ranks.forEach(function (p) { plotDot(p, a, 3.6, purple); });
    activeList.forEach(function (p) { plotDot(p, a, 6.5, amber, true); });
    if (queryPoint) plotDot(queryPoint, a, 5.5, green);
    if (pointer) plotDot(pointer, a, 6.5, blue, true);
}

function clickRanks(x, y, h) {
    var limit = pageSize(h);
    if (y >= h - 24) {
        if (x < 57) page = Math.max(0, page - 1);
        if (x > 105 && x < 168) page = Math.min(Math.max(0, Math.ceil(ranks.length / limit) - 1), page + 1);
        redraw();
        return;
    }
    var row = Math.floor((y - 23) / 23);
    var item = ranks[page * limit + row];
    if (row >= 0 && row < limit && item) outlet(0, 'preview', item.id);
}

function onclick(x, y) {
    var a = size();
    if (kind === 'ranks') clickRanks(x, y, a[1]);
    if (kind !== 'plot') return;
    var area = plotArea(a[0], a[1]);
    var nearest, best = 9 * 9;
    pointsList.concat(ranks).forEach(function (item) {
        var pt = screenPoint(item, area);
        var dx = x - pt[0], dy = y - pt[1], distance = dx * dx + dy * dy;
        if (distance <= best) { nearest = item; best = distance; }
    });
    if (nearest) {
        outlet(0, 'preview', nearest.id);
    }
}
onclick.local = 1;

function points() {
    if (kind !== 'plot') return;
    var values = arrayfromargs(arguments);
    for (var i = 0; i + 2 < values.length; i += 3) {
        pointsList.push({ id: values[i], x: values[i + 1], y: values[i + 2] });
    }
}
function plotreset(maxHz) {
    if (kind !== 'plot') return;
    domain = maxHz;
    pointsList = [];
    pointer = null;
}
function plotdone() { if (kind === 'plot') redraw(); }

function waveclear() { if (kind === 'wave') wave = []; }
function wavepart() { if (kind === 'wave') wave = wave.concat(arrayfromargs(arguments)); }
function wavedone() { if (kind === 'wave') redraw(); }
function playhead(f) { if (kind === 'wave') { fraction = f; redraw(); } }
function cursor(f, x, y) {
    if (kind === 'wave') fraction = f;
    if (kind === 'plot') queryPoint = { x: x, y: y };
    if (kind !== 'ranks') redraw();
}

function resultstart() { ranks = []; }
function candidate(id, local, score, x, y, name) {
    if (kind !== 'wave') ranks.push({ id: id, local: local, score: score, x: x, y: y, name: name });
}
function resultend() { if (kind !== 'wave') redraw(); }
function active(on) {
    queryActive = on !== 0;
    if (kind === 'wave') { redraw(); return; }
    var data = arrayfromargs(arguments);
    activeList = [];
    for (var i = 1; i + 2 < data.length; i += 3) activeList.push({ id: data[i], x: data[i + 1], y: data[i + 2] });
    redraw();
}
function previewmark(id) {
    preview = id;
    if (kind === 'plot') {
        pointer = id < 0 ? null : ranks.concat(pointsList).filter(function (p) { return p.id === id; })[0];
    }
    if (kind !== 'wave') redraw();
}
