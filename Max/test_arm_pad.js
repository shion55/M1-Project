autowatch = 1;
inlets = 1;
outlets = 1;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var player = Number(jsarguments[1]);
var testing = false;
var enabled = false;
var focused = false;
var windowActive = true;
var draggedHand = null;
var performanceHand = null;
var bandEditing = false;
var bandEnabled = false;
var bandHalfWidth = 12;
var bandCurve = [];
var bandStroke = null;
var bandAccent = [0.922, 0.710, 0.330]; // M1_Base selection color
var held = {};
var hands = {
    L: { az: 180, up: -90, valid: false, color: [0.28, 0.78, 1, 1] },
    R: { az: 180, up: -90, valid: false, color: [1, 0.69, 0.34, 1] }
};
// Max key/keyup outlet 4 uses platform-independent key codes.
var directions = {
    97: ["L", -1, 0], 115: ["L", 0, -1], 100: ["L", 1, 0], 119: ["L", 0, 1],
    "-11": ["R", -1, 0], "-12": ["R", 1, 0], "-10": ["R", 0, -1], "-9": ["R", 0, 1]
};
var movement = new Task(step, this);
movement.interval = 25;

function clamp(value, low, high) {
    return Math.max(low, Math.min(high, value));
}

function plot() {
    var size = mgraphics.size;
    return { x: 34, y: 25, w: Math.max(1, size[0] - 52), h: Math.max(1, size[1] - 73) };
}

function label(text, x, y, color) {
    mgraphics.set_source_rgba(color);
    mgraphics.move_to(x, y);
    mgraphics.show_text(text);
}

function line(x1, y1, x2, y2, color) {
    mgraphics.set_source_rgba(color);
    mgraphics.move_to(x1, y1);
    mgraphics.line_to(x2, y2);
    mgraphics.stroke();
}

function paint() {
    var p = plot();
    var size = mgraphics.size;
    var textColor = [0.81, 0.85, 0.88, 1];
    var gridColor = [0.25, 0.29, 0.33, 1];
    var axisColor = [0.47, 0.52, 0.57, 1];
    mgraphics.set_source_rgba(0.10, 0.12, 0.15, 1);
    mgraphics.rectangle(0, 0, size[0], size[1]);
    mgraphics.fill();
    mgraphics.set_line_width(1);
    mgraphics.select_font_face("Arial");
    mgraphics.set_font_size(9);

    drawBand(p);
    var az, up, x, y;
    for (az = 0; az <= 360; az += 45) {
        x = p.x + p.w * az / 360;
        line(x, p.y, x, p.y + p.h, az === 180 ? axisColor : gridColor);
        if (az % 90 === 0) label(az + "\u00b0", x - (az < 100 ? 6 : 10), p.y + p.h + 13, textColor);
    }
    for (up = -90; up <= 90; up += 30) {
        y = p.y + p.h * (90 - up) / 180;
        line(p.x, y, p.x + p.w, y, up === 0 ? axisColor : gridColor);
        label(up + "\u00b0", 6, y + 3, textColor);
    }

    var heading = bandEditing ? "BAND EDIT  |  DRAG TO DRAW" :
        focused && testing ? "KEYBOARD ACTIVE" : "CLICK TO SELECT";
    label(heading, 8, 14, textColor);
    drawHand("L", p, 8, size[1] - 8);
    drawHand("R", p, 110, size[1] - 8);
    if (bandEditing || (focused && testing)) {
        if (bandEditing) mgraphics.set_source_rgba(bandAccent.concat(1));
        else mgraphics.set_source_rgba(0.66, 0.76, 0.86, 1);
        mgraphics.rectangle(0.5, 0.5, size[0] - 1, size[1] - 1);
        mgraphics.stroke();
    }
}

function bandPoint(p, i, offset, first) {
    var elevation = clamp(bandCurve[i % bandCurve.length] + offset, -90, 90);
    var x = p.x + p.w * i / bandCurve.length;
    var y = p.y + p.h * (90 - elevation) / 180;
    if (first) mgraphics.move_to(x, y);
    else mgraphics.line_to(x, y);
}

function drawBand(p) {
    var count = bandCurve.length;
    if (!count) return;
    mgraphics.set_source_rgba(bandAccent.concat(bandEnabled || bandEditing ? 0.27 : 0.10));
    var i;
    for (i = 0; i <= count; i++) bandPoint(p, i, bandHalfWidth, i === 0);
    for (i = count; i >= 0; i--) bandPoint(p, i, -bandHalfWidth, false);
    mgraphics.close_path();
    mgraphics.fill();
    mgraphics.set_source_rgba(bandAccent.concat(bandEnabled || bandEditing ? 0.90 : 0.36));
    mgraphics.set_line_width(1.5);
    for (i = 0; i <= count; i++) bandPoint(p, i, 0, i === 0);
    mgraphics.stroke();
    mgraphics.set_line_width(1);
}

function band_state(on, editing, width) {
    var nextEditing = editing !== 0;
    if (nextEditing !== bandEditing) stopMovement();
    bandEditing = nextEditing;
    bandEnabled = on !== 0;
    bandHalfWidth = width;
    bandCurve = arrayfromargs(arguments).slice(6);
    mgraphics.redraw();
}

function drawHand(side, p, textX, textY) {
    var hand = hands[side];
    var x = p.x + p.w * hand.az / 360;
    var y = p.y + p.h * (90 - hand.up) / 180;
    mgraphics.set_source_rgba(hand.color);
    // Distinct shapes keep both cursors visible at the same coordinates.
    if (side === "L") mgraphics.ellipse(x - 6, y - 6, 12, 12);
    else mgraphics.rectangle(x - 4, y - 4, 8, 8);
    if (hand.valid && enabled && testing && side === "R") mgraphics.fill();
    else mgraphics.stroke();
    label(side + "  " + hand.az + "\u00b0 / " + hand.up + "\u00b0", textX, textY, hand.color);
}

function onresize() {
    mgraphics.redraw();
}
onresize.local = 1;

function onclick(x, y, button, modifier, shift) {
    var p = plot();
    var onPlot = x >= p.x && x <= p.x + p.w && y >= p.y && y <= p.y + p.h;
    if (bandEditing) {
        if (onPlot) drawStroke(x, y);
        return;
    }
    if (!testing) return;
    outlet(0, player);
    if (!enabled || !onPlot) return;
    draggedHand = shift ? "R" : "L";
    movePointer(x, y);
}
onclick.local = 1;

function ondrag(x, y, button) {
    if (bandEditing) {
        if (!button) bandStroke = null;
        else if (bandStroke) drawStroke(x, y);
        return;
    }
    if (!button) draggedHand = null;
    if (draggedHand !== null && testing && enabled) movePointer(x, y);
}
ondrag.local = 1;

function drawStroke(x, y) {
    var p = plot();
    var point = {
        az: 360 * clamp((x - p.x) / p.w, 0, 1),
        up: 90 - 180 * clamp((y - p.y) / p.h, 0, 1)
    };
    var previous = bandStroke || point;
    bandStroke = point;
    messnamed("m1_band_control", "stroke", previous.az, previous.up, point.az, point.up);
}

function movePointer(x, y) {
    var p = plot();
    var hand = hands[draggedHand];
    hand.az = Math.round(360 * clamp((x - p.x) / p.w, 0, 1));
    hand.up = Math.round(90 - 180 * clamp((y - p.y) / p.h, 0, 1));
    hand.valid = true;
    performanceHand = draggedHand;
    publish();
    mgraphics.redraw();
}

function focus(value) {
    var selected = player === value;
    if (focused === selected) return;
    focused = selected;
    if (!focused) stopMovement();
    mgraphics.redraw();
}

function windowactive(value) {
    windowActive = value !== 0;
    if (!windowActive) stopMovement();
}

function testmode(value) {
    var nextTesting = value !== 0;
    if (testing === nextTesting) return;
    clearTracking();
    stopMovement();
    testing = nextTesting;
    if (testing) publish();
    else publishPerformanceHand();
    mgraphics.redraw();
}

function msg_int(value) {
    enabled = value !== 0;
    if (!enabled) stopMovement();
    if (testing) publish();
    mgraphics.redraw();
}

function keydown(code) {
    if (bandEditing || !testing || !enabled || !focused || !windowActive || !directions[code] || held[code]) return;
    var starting = Object.keys(held).length === 0;
    held[code] = true;
    performanceHand = directions[code][0];
    step();
    if (starting) movement.repeat();
}

function keyrelease(code) {
    delete held[code];
    if (Object.keys(held).length === 0) movement.cancel();
}

function stopMovement() {
    held = {};
    draggedHand = null;
    bandStroke = null;
    movement.cancel();
}

function step() {
    var delta = { L: [0, 0], R: [0, 0] };
    for (var code in held) {
        var vector = directions[code];
        delta[vector[0]][0] += vector[1];
        delta[vector[0]][1] += vector[2];
    }
    var changed = false;
    for (var side in hands) {
        var hand = hands[side];
        var dx = delta[side][0];
        var dy = delta[side][1];
        if (!dx && !dy) continue;
        var az = hand.az + 3 * dx;
        if (az < 0 || az > 360) az = (az + 360) % 360;
        var up = clamp(hand.up + 3 * dy, -90, 90);
        if (!hand.valid || hand.az !== az || hand.up !== up) changed = true;
        hand.az = az;
        hand.up = up;
        hand.valid = true;
    }
    if (changed) {
        publish();
        mgraphics.redraw();
    }
}

function clearTracking() {
    messnamed("bodyactive" + player, 0);
    for (var side in hands) {
        messnamed(side + "azValid" + player, 0);
        messnamed(side + "upValid" + player, 0);
    }
}

function publishPerformanceHand() {
    if (player !== 1) return;
    var hand = performanceHand && hands[performanceHand];
    if (testing && enabled && hand && hand.valid)
        messnamed("m1_performance_test_hand", hand.az, hand.up, 1);
    else
        messnamed("m1_performance_test_hand", 180, -90, 0);
}

function publish() {
    publishPerformanceHand();
    if (!enabled) {
        clearTracking();
        return;
    }
    for (var side in hands) {
        var hand = hands[side];
        if (!hand.valid) {
            messnamed(side + "azValid" + player, 0);
            messnamed(side + "upValid" + player, 0);
        }
        messnamed(side + "up" + player, hand.up);
        messnamed(side + "azValid" + player, hand.valid ? 1 : 0);
        messnamed(side + "upValid" + player, hand.valid ? 1 : 0);
    }
    messnamed("bodyactive" + player, 1);
    // Refresh the selected angles after the arm selector has evaluated both hands.
    for (var arm in hands) {
        messnamed(arm + "up" + player, hands[arm].up);
        messnamed(arm + "az" + player, hands[arm].az);
    }
}
