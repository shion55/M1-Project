/* 本番用の散布図。分析と発音は担当せず、Max から届いた点を描画する。 */
inlets = 1;
outlets = 0;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var corpus = [], pending = null, hands = {}, grains = {};
var expire = new Task(expireGrains, this);

var colors = {
    background: [0.12, 0.15, 0.20, 1],
    grid: [0.23, 0.29, 0.36, 1],
    text: [0.67, 0.73, 0.82, 1],
    corpus: [0.59, 0.66, 0.76, 0.62],
    candidate: [0.77, 0.61, 1, 1],
    cursor: [0.37, 0.91, 0.72, 1],
    query: [0.36, 0.79, 1, 1],
    archive: [1, 0.78, 0.42, 1]
};

function expireGrains() {
    var now = Date.now();
    var nearest = Infinity;
    var changed = false;
    Object.keys(grains).forEach(function (key) {
        var grain = grains[key];
        if (grain.until <= now) {
            delete grains[key];
            changed = true;
        } else nearest = Math.min(nearest, grain.until);
    });
    expire.cancel();
    if (isFinite(nearest)) expire.schedule(Math.max(1, nearest - now));
    if (changed) mgraphics.redraw();
}

function color(c) { mgraphics.set_source_rgba(c[0], c[1], c[2], c[3]); }
function label(text, x, y) {
    color(colors.text);
    mgraphics.select_font_face('Arial');
    mgraphics.set_font_size(11);
    mgraphics.move_to(x, y);
    mgraphics.show_text(String(text));
}

function paint() {
    var w = mgraphics.size[0], h = mgraphics.size[1];
    var left = 44, top = 24, innerW = Math.max(1, w - 70), innerH = Math.max(1, h - 54);
    color(colors.background);
    mgraphics.rectangle(0, 0, w, h);
    mgraphics.fill();
    color(colors.grid);
    for (var i = 0; i <= 4; i++) {
        mgraphics.rectangle(left + innerW * i / 4, top, 1, innerH);
        mgraphics.rectangle(left, top + innerH * i / 4, innerW, 1);
    }
    mgraphics.fill();
    label('周期性', 10, 15);
    label('スペクトル重心 (Hz)', w / 2 - 60, h - 3);
    for (var tick = 0; tick <= 4; tick++) {
        label(tick * 1500, left + innerW * tick / 4 - 7, h - 15);
        if (tick % 2 === 0) label((1 - tick / 4).toFixed(1), 17, top + innerH * tick / 4 + 3);
    }

    function x(value) { return left + innerW * Math.max(0, Math.min(1, value / 6000)); }
    function y(value) { return top + innerH * (1 - Math.max(0, Math.min(1, value))); }
    function dot(px, py, radius, c, ring) {
        color(c);
        mgraphics.ellipse(x(px) - radius, y(py) - radius, radius * 2, radius * 2);
        if (ring) {
            mgraphics.set_line_width(1.7);
            mgraphics.stroke();
        } else mgraphics.fill();
    }

    color(colors.corpus);
    for (var p = 0; p + 1 < corpus.length; p += 2) {
        mgraphics.rectangle(x(corpus[p]) - 1, y(corpus[p + 1]) - 1, 2, 2);
    }
    mgraphics.fill();
    Object.keys(hands).forEach(function (hand) {
        var row = hands[hand];
        for (var j = 2; j + 1 < row.length; j += 2) dot(row[j], row[j + 1], 3.2, colors.candidate);
        dot(row[0], row[1], 4.2, colors.cursor);
    });
    Object.keys(grains).forEach(function (key) {
        var grain = grains[key];
        dot(grain.x, grain.y, grain.kind === 'query' ? 5.5 : 8, colors[grain.kind], true);
    });
}

function plot_begin(id) { pending = { id: id, points: [] }; }
function plot_points(id) {
    if (pending && pending.id === id) pending.points = pending.points.concat(arrayfromargs(arguments).slice(1));
}
function plot_end(id) {
    if (!pending || pending.id !== id) return;
    corpus = pending.points;
    pending = null;
    mgraphics.redraw();
}
function hand_points(hand) {
    hands[hand] = arrayfromargs(arguments).slice(1);
    mgraphics.redraw();
}
function hide_hand(hand) {
    delete hands[hand];
    mgraphics.redraw();
}
function clear_live() {
    hands = {};
    grains = {};
    expire.cancel();
    mgraphics.redraw();
}
function sounding(kind, x, y, duration) {
    if ((kind !== 'query' && kind !== 'archive') ||
        !isFinite(x) || !isFinite(y) || !isFinite(duration) || duration <= 0) return;
    var key = [kind, x, y].join(':');
    var previous = grains[key];
    // 短いグレインも描画フレームの間で消えないようにする。
    var until = Date.now() + Math.max(75, duration);
    grains[key] = { kind: kind, x: x, y: y, until: previous ? Math.max(until, previous.until) : until };
    expireGrains();
    if (!previous) mgraphics.redraw();
}
function notifydeleted() { expire.cancel(); }
