var noteShaders = [];
public var rgbEnabled = true;
var yellowShaderCache = null;

function createShaderForNote(noteId) {
    var shader = new CustomShader("rgbpalette");

    var rR = 1.0;
    var rG = 0.0;
    var rB = 0.0;
    var gR = 0.0;
    var gG = 1.0;
    var gB = 0.0;
    var bR = 0.0;
    var bG = 0.0;
    var bB = 1.0;

    var id = noteId % 4;

    if (id == 0) { // LEFT
        rR = 194 / 255.0;
        rG = 75 / 255.0;
        rB = 153 / 255.0;
        gR = 255 / 255.0;
        gG = 255 / 255.0;
        gB = 255 / 255.0;
        bR = 60 / 255.0;
        bG = 31 / 255.0;
        bB = 86 / 255.0;
    } else if (id == 1) { // DOWN
        rR = 0 / 255.0;
        rG = 255 / 255.0;
        rB = 255 / 255.0;
        gR = 255 / 255.0;
        gG = 255 / 255.0;
        gB = 255 / 255.0;
        bR = 21 / 255.0;
        bG = 66 / 255.0;
        bB = 183 / 255.0;
    } else if (id == 2) { // UP
        rR = 18 / 255.0;
        rG = 250 / 255.0;
        rB = 5 / 255.0;
        gR = 255 / 255.0;
        gG = 255 / 255.0;
        gB = 255 / 255.0;
        bR = 10 / 255.0;
        bG = 68 / 255.0;
        bB = 71 / 255.0;
    } else if (id == 3) { // RIGHT
        rR = 249 / 255.0;
        rG = 57 / 255.0;
        rB = 63 / 255.0;
        gR = 255 / 255.0;
        gG = 255 / 255.0;
        gB = 255 / 255.0;
        bR = 101 / 255.0;
        bG = 16 / 255.0;
        bB = 56 / 255.0;
    }

    shader.uR = [rR, rG, rB];
    shader.uG = [gR, gG, gB];
    shader.uB = [bR, bG, bB];
    shader.uMult = 1.0;

    return shader;
}

function createYellowShader() {
    var shader = new CustomShader("rgbpalette");

    shader.uR = [251 / 255.0, 244 / 255.0, 7 / 255.0];  
    shader.uG = [1.0, 1.0, 1.0];   
    shader.uB = [126 / 255.0, 114 / 255.0, 46 / 255.0];  
    shader.uMult = 1.0;
    
    return shader;
}

function postCreate() {
    if (!rgbEnabled) return;

    noteShaders = [];
    for (i in 0...4) {
        noteShaders.push(createShaderForNote(i));
    }
    
    yellowShaderCache = createYellowShader();

    updateAllStrums();
}

function updateAllStrums() {
    for (si in 0...strumLines.members.length) {
        var strumLine = strumLines.members[si];
        if (strumLine == null) continue;
        for (j in 0...strumLine.members.length) {
            var strum = strumLine.members[j];
            if (strum == null) continue;
            applyStrumShader(strum, j, si);
        }
    }
}

function applyStrumShader(strum, idx, strumLineIndex) {
    if (strum == null) return;
    var id = idx % 4;
    if (id < 0) id = 0;
    if (id >= noteShaders.length) return;
    var curAnim = strum.getAnim();
    
    if (curAnim == "confirm" || curAnim == "pressed") {
        if (strumLineIndex == 3) {
            strum.shader = yellowShaderCache;
            strum.antialiasing = false;
        } else {
            strum.shader = noteShaders[id];
            strum.antialiasing = false;
        }
    } else {
        strum.shader = null;
        strum.antialiasing = false;
    }
}

function onNoteCreation(event) {
    

    if (!rgbEnabled) return;
    var note = event.note;
    if (note == null) return;
    var id = note.noteData % 4;
    if (id < 0) id = 0;
    
    if (event.strumLineID == 3) {
        note.shader = yellowShaderCache;
        note.antialiasing = false;
    } else {
        if (id < noteShaders.length) {
            note.shader = noteShaders[id];
            note.antialiasing = false;
        }
    }
}

function onNoteHit(event) {
    if (!rgbEnabled) return;
    if (noteShaders.length < 4) return;
    var note = event.note;
    if (note == null) return;

    for (si in 0...strumLines.members.length) {
        var strumLine = strumLines.members[si];
        if (strumLine == null) continue;
        if (note.strumLine != strumLine) continue;

        var strumIdx = note.noteData % strumLine.members.length;
        if (strumIdx < 0) strumIdx = 0;
        var strum = strumLine.members[strumIdx];
        if (strum != null) {
            var id = strumIdx % 4;
            if (id < noteShaders.length) {
                    strum.shader = noteShaders[id];
                    strum.antialiasing = false;
            }
        }
        break;
    }
}

function onPlayerHit(event) {
    onNoteHit(event);
}

function onDadHit(event) {
    onNoteHit(event);
}

function onInputUpdate(event) {
    if (!rgbEnabled) return;
    if (noteShaders.length < 4) return;

    var justPressed = event.justPressed;
    if (justPressed == null) return;

    var sl = event.strumLine;
    if (sl == null) return;

    var strumLineIndex = -1;
    for (si in 0...strumLines.members.length) {
        if (strumLines.members[si] == sl) {
            strumLineIndex = si;
            break;
        }
    }

    for (j in 0...justPressed.length) {
        if (j >= sl.members.length) break;
        if (justPressed[j] == true) {
            var strum = sl.members[j];
            if (strum == null) continue;
            var id = j % 4;
            if (id < noteShaders.length) {
                    strum.shader = noteShaders[id];
                    strum.antialiasing = false;
            }
        }
    }
}

function onSplashShown(event) {
    if (!rgbEnabled) return;
    if (noteShaders.length < 4) return;

    var splash = event.splash;
    var strum = event.strum;

    if (splash == null) return;
    if (strum == null) return;

    var id = strum.ID % 4;
    if (id < 0) id = 0;

    var strumLineIndex = -1;
    for (si in 0...strumLines.members.length) {
        var strumLine = strumLines.members[si];
        if (strumLine == null) continue;
        for (j in 0...strumLine.members.length) {
            if (strumLine.members[j] == strum) {
                strumLineIndex = si;
                break;
            }
        }
        if (strumLineIndex != -1) break;
    }

    if (id < noteShaders.length) {
        splash.shader = noteShaders[id];
        splash.antialiasing = false;
    }
}

function update(elapsed) {
    if (!rgbEnabled) return;
    if (noteShaders.length < 4) return;

    for (si in 0...strumLines.members.length) {
        var strumLine = strumLines.members[si];
        if (strumLine == null) continue;
        for (j in 0...strumLine.members.length) {
            var strum = strumLine.members[j];
            if (strum == null) continue;
            var id = j % 4;
            var curAnim = strum.getAnim();

            if (curAnim == "confirm" || curAnim == "pressed") {
                    strum.shader = noteShaders[id];
                    strum.antialiasing = false;
            } else {
                if (strum.shader != null) {
                    strum.shader = null;
                    strum.antialiasing = false;

                }
            }
        }

    for (si in 0...strumLines.members.length) {
        var strumLine = strumLines.members[si];
        if (strumLine == null) continue;
        if (strumLine.notes == null) continue;
        
        strumLine.notes.forEachAlive(function(note) {
            if (note == null) return;
            var id = note.noteData % 4;
            if (id < 0) id = 0;
            
                if (id < noteShaders.length) {
                    if (note.shader != noteShaders[id]) {
                        note.shader = noteShaders[id];
                        note.antialiasing = false;
                    }
                }
        });
    }

    if (PlayState.instance != null && PlayState.instance.splashHandler != null) {
        var handler = PlayState.instance.splashHandler;
        for (i in 0...handler.members.length) {
            var splash = handler.members[i];
            if (splash == null) continue;
            if (!splash.visible) continue;
            if (!splash.active) continue;

            var splashStrumID = splash.strumID;
            if (splashStrumID == null) continue;

            var id = splashStrumID % 4;
            if (id < 0) id = 0;
            
            if (id < noteShaders.length) {
                if (splash.shader != noteShaders[id]) {
                    splash.shader = noteShaders[id];
                    splash.antialiasing = false;
                }
            }
        }
    }
}
}