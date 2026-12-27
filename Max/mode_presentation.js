/* Show only the selected mode's controls in Presentation. */
inlets = 1;
outlets = 0;

function msg_int(mode) {
    for (var object = this.patcher.firstobject; object; object = object.nextobject) {
        var match = /^(interaction|performance)_ui_/.exec(object.varname || "");
        if (!match) continue;
        var objectMode = match[1] === "interaction" ? 1 : 2;
        object.setattr("hidden", mode === objectMode ? 0 : 1);
    }
}
