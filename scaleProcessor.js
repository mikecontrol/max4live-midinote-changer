inlets = 1;
outlets = 3;

// Scales as semitone offsets from root (0-11)
var scales = {
    major: [0, 2, 4, 5, 7, 9, 11],
    minor: [0, 2, 3, 5, 7, 8, 10],
    dorian: [0, 2, 3, 5, 7, 9, 10],
    phrygian: [0, 1, 3, 5, 7, 8, 10],
    lydian: [0, 2, 4, 6, 7, 9, 11],
    mixolydian: [0, 2, 4, 5, 7, 9, 10],
    minorPentatonic: [0, 3, 5, 7, 10],
    majorPentatonic: [0, 2, 4, 7, 9],
    blues: [0, 3, 5, 6, 7, 10],
    chromatic: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
};

var root = 0;                  // 0 = C, 1 = C#, ... 11 = B
var currentScaleName = "major";
var currentScale = scales[currentScaleName];
var activeNotes = {};          // original pitch -> transposed pitch
var visualKeys = [0,0,0,0,0,0,0,0,0,0,0,0];
var noteNames = ["C","C#","D","D#","E","F","F#","G","G#","A","A#","B"];

function list(pitch, velocity) {
    if (arguments.length < 2) return;

    pitch = Math.round(pitch);
    velocity = Math.round(velocity);

    if (pitch < 0 || pitch > 127) return;

    if (velocity === 0) {
        // NOTE-OFF: use the stored transposed pitch so notes don't hang
        var transposedOff = activeNotes[pitch];
        if (transposedOff !== undefined) {
            outlet(0, [transposedOff, 0]);
            delete activeNotes[pitch];
            setVisualKey(transposedOff, 0);
        } else {
            outlet(0, [pitch, 0]);
        }
    } else {
        // NOTE-ON: snap to nearest scale degree
        var relative = ((pitch - root) % 12 + 12) % 12;
        var nearestDegree = findNearest(currentScale, relative);
        var diff = nearestDegree - relative;
        var transposed = pitch + diff;

        // Keep inside valid MIDI range
        while (transposed < 0) transposed += 12;
        while (transposed > 127) transposed -= 12;

        activeNotes[pitch] = transposed;

        outlet(0, [transposed, velocity]);
        setVisualKey(transposed, 1);

        var inputName = noteNames[relative];
        var targetName = noteNames[((root + nearestDegree) % 12 + 12) % 12];
        outlet(1, ["set", "in: " + inputName + " -> out: " + targetName]);
    }
}

function findNearest(degrees, value) {
    var nearest = degrees[0];
    var minDist = Math.abs(value - nearest);

    for (var i = 1; i < degrees.length; i++) {
        var dist = Math.abs(value - degrees[i]);
        if (dist < minDist) {
            minDist = dist;
            nearest = degrees[i];
        }
    }
    return nearest;
}

function setRoot(r) {
    root = ((r % 12) + 12) % 12;
    updateInfo();
}

function setScale(name) {
    if (scales[name]) {
        currentScaleName = name;
        currentScale = scales[name];
        updateInfo();
    }
}

function updateInfo() {
    outlet(1, ["set", noteNames[root] + " " + currentScaleName]);
}

function setVisualKey(pitch, state) {
    var keyIndex = ((pitch % 12) + 12) % 12;
    visualKeys[keyIndex] = state;
    for (var i = 0; i < 12; i++) {
        outlet(2, visualKeys[i]);
    }
}
