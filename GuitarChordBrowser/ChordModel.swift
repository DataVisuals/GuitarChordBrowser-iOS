import Foundation

enum ChordType: String, CaseIterable {
    case major = "Major"
    case minor = "Minor"
    case seventh = "7th"
    case majorSeventh = "Major 7th"
    case minorSeventh = "Minor 7th"
    case suspended = "Suspended"
    case suspended2 = "sus2"
    case sixth = "6th"
    case ninth = "9th"
    case diminished = "Diminished"
    case augmented = "Augmented"
    case powerChord = "Power Chord"
    case halfDiminished = "Half Diminished"
    case add9 = "add9"

    var displayName: String {
        return self.rawValue
    }
}

enum FingerPosition {
    case open
    case muted
    case fretted(fret: Int, finger: Int)
}

struct Chord: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let fullName: String
    let type: ChordType
    let root: String
    let fingering: [FingerPosition]
    let notes: [String]

    static func == (lhs: Chord, rhs: Chord) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

class ChordLibrary: ObservableObject {
    @Published var chords: [Chord] = []

    init() {
        loadChords()
    }

    private func loadChords() {
        chords = [
            // Major chords
            Chord(name: "C", fullName: "C Major", type: .major, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2), .open, .fretted(fret: 1, finger: 1), .open],
                  notes: ["C", "E", "G"]),

            Chord(name: "D", fullName: "D Major", type: .major, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2)],
                  notes: ["D", "F#", "A"]),

            Chord(name: "E", fullName: "E Major", type: .major, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 2), .fretted(fret: 2, finger: 3), .fretted(fret: 1, finger: 1), .open, .open],
                  notes: ["E", "G#", "B"]),

            Chord(name: "F", fullName: "F Major", type: .major, root: "F",
                  fingering: [.fretted(fret: 1, finger: 1), .fretted(fret: 1, finger: 1), .fretted(fret: 2, finger: 2), .fretted(fret: 3, finger: 4), .fretted(fret: 3, finger: 3), .fretted(fret: 1, finger: 1)],
                  notes: ["F", "A", "C"]),

            Chord(name: "G", fullName: "G Major", type: .major, root: "G",
                  fingering: [.fretted(fret: 3, finger: 2), .fretted(fret: 2, finger: 1), .open, .open, .open, .fretted(fret: 3, finger: 3)],
                  notes: ["G", "B", "D"]),

            Chord(name: "A", fullName: "A Major", type: .major, root: "A",
                  fingering: [.muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 2), .fretted(fret: 2, finger: 3), .open],
                  notes: ["A", "C#", "E"]),

            Chord(name: "B", fullName: "B Major", type: .major, root: "B",
                  fingering: [.fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 1), .fretted(fret: 4, finger: 3), .fretted(fret: 4, finger: 4), .fretted(fret: 4, finger: 2), .fretted(fret: 2, finger: 1)],
                  notes: ["B", "D#", "F#"]),

            // Minor chords
            Chord(name: "Am", fullName: "A Minor", type: .minor, root: "A",
                  fingering: [.muted, .open, .fretted(fret: 2, finger: 2), .fretted(fret: 2, finger: 3), .fretted(fret: 1, finger: 1), .open],
                  notes: ["A", "C", "E"]),

            Chord(name: "Dm", fullName: "D Minor", type: .minor, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 2), .fretted(fret: 3, finger: 3), .fretted(fret: 1, finger: 1)],
                  notes: ["D", "F", "A"]),

            Chord(name: "Em", fullName: "E Minor", type: .minor, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 2), .fretted(fret: 2, finger: 3), .open, .open, .open],
                  notes: ["E", "G", "B"]),

            Chord(name: "Fm", fullName: "F Minor", type: .minor, root: "F",
                  fingering: [.fretted(fret: 1, finger: 1), .fretted(fret: 1, finger: 1), .fretted(fret: 1, finger: 1), .fretted(fret: 3, finger: 4), .fretted(fret: 4, finger: 3), .fretted(fret: 1, finger: 1)],
                  notes: ["F", "Ab", "C"]),

            Chord(name: "Gm", fullName: "G Minor", type: .minor, root: "G",
                  fingering: [.fretted(fret: 3, finger: 1), .fretted(fret: 3, finger: 1), .fretted(fret: 3, finger: 1), .fretted(fret: 5, finger: 3), .fretted(fret: 6, finger: 4), .fretted(fret: 3, finger: 1)],
                  notes: ["G", "Bb", "D"]),

            Chord(name: "Cm", fullName: "C Minor", type: .minor, root: "C",
                  fingering: [.fretted(fret: 3, finger: 1), .fretted(fret: 3, finger: 1), .fretted(fret: 5, finger: 3), .fretted(fret: 5, finger: 4), .fretted(fret: 4, finger: 2), .fretted(fret: 3, finger: 1)],
                  notes: ["C", "Eb", "G"]),

            // 7th chords
            Chord(name: "C7", fullName: "C Dominant 7th", type: .seventh, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2), .fretted(fret: 3, finger: 4), .fretted(fret: 1, finger: 1), .open],
                  notes: ["C", "E", "G", "Bb"]),

            Chord(name: "D7", fullName: "D Dominant 7th", type: .seventh, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 2), .fretted(fret: 1, finger: 1), .fretted(fret: 2, finger: 3)],
                  notes: ["D", "F#", "A", "C"]),

            Chord(name: "E7", fullName: "E Dominant 7th", type: .seventh, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 2), .open, .fretted(fret: 1, finger: 1), .open, .open],
                  notes: ["E", "G#", "B", "D"]),

            Chord(name: "G7", fullName: "G Dominant 7th", type: .seventh, root: "G",
                  fingering: [.fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2), .open, .open, .open, .fretted(fret: 1, finger: 1)],
                  notes: ["G", "B", "D", "F"]),

            Chord(name: "A7", fullName: "A Dominant 7th", type: .seventh, root: "A",
                  fingering: [.muted, .open, .fretted(fret: 2, finger: 2), .open, .fretted(fret: 2, finger: 3), .open],
                  notes: ["A", "C#", "E", "G"]),

            // Suspended chords
            Chord(name: "Dsus4", fullName: "D Suspended 4th", type: .suspended, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 3, finger: 2), .fretted(fret: 3, finger: 3)],
                  notes: ["D", "G", "A"]),

            Chord(name: "Asus4", fullName: "A Suspended 4th", type: .suspended, root: "A",
                  fingering: [.muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 2), .fretted(fret: 3, finger: 3), .open],
                  notes: ["A", "D", "E"]),

            Chord(name: "Esus4", fullName: "E Suspended 4th", type: .suspended, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 2), .fretted(fret: 2, finger: 3), .open, .open],
                  notes: ["E", "A", "B"]),

            // Sharp/Flat Major Chords
            Chord(name: "C#", fullName: "C# Major", type: .major, root: "C#",
                  fingering: [.fretted(fret: 4, finger: 1), .fretted(fret: 4, finger: 1), .fretted(fret: 6, finger: 3), .fretted(fret: 6, finger: 4), .fretted(fret: 6, finger: 2), .fretted(fret: 4, finger: 1)],
                  notes: ["C#", "F", "G#"]),

            Chord(name: "D#", fullName: "D# Major", type: .major, root: "D#",
                  fingering: [.fretted(fret: 6, finger: 1), .fretted(fret: 6, finger: 1), .fretted(fret: 8, finger: 3), .fretted(fret: 8, finger: 4), .fretted(fret: 8, finger: 2), .fretted(fret: 6, finger: 1)],
                  notes: ["D#", "G", "A#"]),

            Chord(name: "F#", fullName: "F# Major", type: .major, root: "F#",
                  fingering: [.fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 1), .fretted(fret: 3, finger: 2), .fretted(fret: 4, finger: 4), .fretted(fret: 4, finger: 3), .fretted(fret: 2, finger: 1)],
                  notes: ["F#", "A#", "C#"]),

            Chord(name: "G#", fullName: "G# Major", type: .major, root: "G#",
                  fingering: [.fretted(fret: 4, finger: 1), .fretted(fret: 6, finger: 3), .fretted(fret: 6, finger: 4), .fretted(fret: 5, finger: 2), .fretted(fret: 4, finger: 1), .fretted(fret: 4, finger: 1)],
                  notes: ["G#", "C", "D#"]),

            Chord(name: "A#", fullName: "A# Major", type: .major, root: "A#",
                  fingering: [.fretted(fret: 1, finger: 1), .fretted(fret: 1, finger: 1), .fretted(fret: 3, finger: 3), .fretted(fret: 3, finger: 4), .fretted(fret: 3, finger: 2), .fretted(fret: 1, finger: 1)],
                  notes: ["A#", "D", "F"]),

            // Sharp/Flat Minor Chords
            Chord(name: "C#m", fullName: "C# Minor", type: .minor, root: "C#",
                  fingering: [.fretted(fret: 4, finger: 1), .fretted(fret: 4, finger: 1), .fretted(fret: 6, finger: 3), .fretted(fret: 6, finger: 4), .fretted(fret: 5, finger: 2), .fretted(fret: 4, finger: 1)],
                  notes: ["C#", "E", "G#"]),

            Chord(name: "D#m", fullName: "D# Minor", type: .minor, root: "D#",
                  fingering: [.fretted(fret: 6, finger: 1), .fretted(fret: 6, finger: 1), .fretted(fret: 8, finger: 3), .fretted(fret: 8, finger: 4), .fretted(fret: 7, finger: 2), .fretted(fret: 6, finger: 1)],
                  notes: ["D#", "F#", "A#"]),

            Chord(name: "F#m", fullName: "F# Minor", type: .minor, root: "F#",
                  fingering: [.fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 1), .fretted(fret: 4, finger: 4), .fretted(fret: 4, finger: 3), .fretted(fret: 2, finger: 1)],
                  notes: ["F#", "A", "C#"]),

            Chord(name: "G#m", fullName: "G# Minor", type: .minor, root: "G#",
                  fingering: [.fretted(fret: 4, finger: 1), .fretted(fret: 4, finger: 1), .fretted(fret: 4, finger: 1), .fretted(fret: 6, finger: 3), .fretted(fret: 6, finger: 4), .fretted(fret: 4, finger: 1)],
                  notes: ["G#", "B", "D#"]),

            Chord(name: "A#m", fullName: "A# Minor", type: .minor, root: "A#",
                  fingering: [.fretted(fret: 1, finger: 1), .fretted(fret: 1, finger: 1), .fretted(fret: 3, finger: 3), .fretted(fret: 3, finger: 4), .fretted(fret: 2, finger: 2), .fretted(fret: 1, finger: 1)],
                  notes: ["A#", "C#", "F"]),

            Chord(name: "Bm", fullName: "B Minor", type: .minor, root: "B",
                  fingering: [.fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 1), .fretted(fret: 4, finger: 3), .fretted(fret: 4, finger: 4), .fretted(fret: 3, finger: 2), .fretted(fret: 2, finger: 1)],
                  notes: ["B", "D", "F#"]),

            // Major 7th Chords
            Chord(name: "Cmaj7", fullName: "C Major 7th", type: .majorSeventh, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2), .open, .open, .open],
                  notes: ["C", "E", "G", "B"]),

            Chord(name: "Dmaj7", fullName: "D Major 7th", type: .majorSeventh, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 2), .fretted(fret: 2, finger: 3)],
                  notes: ["D", "F#", "A", "C#"]),

            Chord(name: "Emaj7", fullName: "E Major 7th", type: .majorSeventh, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 2), .fretted(fret: 1, finger: 1), .fretted(fret: 1, finger: 1), .open, .open],
                  notes: ["E", "G#", "B", "D#"]),

            Chord(name: "Fmaj7", fullName: "F Major 7th", type: .majorSeventh, root: "F",
                  fingering: [.fretted(fret: 1, finger: 1), .fretted(fret: 1, finger: 1), .fretted(fret: 2, finger: 2), .fretted(fret: 3, finger: 4), .fretted(fret: 3, finger: 3), .open],
                  notes: ["F", "A", "C", "E"]),

            Chord(name: "Gmaj7", fullName: "G Major 7th", type: .majorSeventh, root: "G",
                  fingering: [.fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2), .open, .open, .open, .fretted(fret: 2, finger: 1)],
                  notes: ["G", "B", "D", "F#"]),

            Chord(name: "Amaj7", fullName: "A Major 7th", type: .majorSeventh, root: "A",
                  fingering: [.muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 1, finger: 1), .fretted(fret: 2, finger: 2), .open],
                  notes: ["A", "C#", "E", "G#"]),

            // Minor 7th Chords
            Chord(name: "Am7", fullName: "A Minor 7th", type: .minorSeventh, root: "A",
                  fingering: [.muted, .open, .fretted(fret: 2, finger: 2), .open, .fretted(fret: 1, finger: 1), .open],
                  notes: ["A", "C", "E", "G"]),

            Chord(name: "Dm7", fullName: "D Minor 7th", type: .minorSeventh, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 2), .fretted(fret: 1, finger: 1), .fretted(fret: 1, finger: 1)],
                  notes: ["D", "F", "A", "C"]),

            Chord(name: "Em7", fullName: "E Minor 7th", type: .minorSeventh, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 2), .open, .open, .open, .open],
                  notes: ["E", "G", "B", "D"]),

            Chord(name: "Gm7", fullName: "G Minor 7th", type: .minorSeventh, root: "G",
                  fingering: [.fretted(fret: 3, finger: 1), .fretted(fret: 3, finger: 1), .fretted(fret: 3, finger: 1), .fretted(fret: 3, finger: 1), .fretted(fret: 6, finger: 4), .fretted(fret: 3, finger: 1)],
                  notes: ["G", "Bb", "D", "F"]),

            // Suspended 2nd Chords
            Chord(name: "Csus2", fullName: "C Suspended 2nd", type: .suspended2, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 2), .open, .open, .fretted(fret: 1, finger: 1), .fretted(fret: 3, finger: 3)],
                  notes: ["C", "D", "G"]),

            Chord(name: "Dsus2", fullName: "D Suspended 2nd", type: .suspended2, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 3, finger: 2), .open],
                  notes: ["D", "E", "A"]),

            Chord(name: "Esus2", fullName: "E Suspended 2nd", type: .suspended2, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 2), .fretted(fret: 1, finger: 1), .open, .open],
                  notes: ["E", "F#", "B"]),

            Chord(name: "Gsus2", fullName: "G Suspended 2nd", type: .suspended2, root: "G",
                  fingering: [.fretted(fret: 3, finger: 2), .open, .open, .open, .fretted(fret: 3, finger: 3), .fretted(fret: 3, finger: 4)],
                  notes: ["G", "A", "D"]),

            Chord(name: "Asus2", fullName: "A Suspended 2nd", type: .suspended2, root: "A",
                  fingering: [.muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 2), .open, .open],
                  notes: ["A", "B", "E"]),

            // 6th Chords
            Chord(name: "C6", fullName: "C 6th", type: .sixth, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2), .fretted(fret: 2, finger: 1), .fretted(fret: 1, finger: 1), .open],
                  notes: ["C", "E", "G", "A"]),

            Chord(name: "D6", fullName: "D 6th", type: .sixth, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 1), .open, .fretted(fret: 2, finger: 2)],
                  notes: ["D", "F#", "A", "B"]),

            Chord(name: "E6", fullName: "E 6th", type: .sixth, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 2), .fretted(fret: 2, finger: 3), .fretted(fret: 1, finger: 1), .fretted(fret: 2, finger: 4), .open],
                  notes: ["E", "G#", "B", "C#"]),

            Chord(name: "A6", fullName: "A 6th", type: .sixth, root: "A",
                  fingering: [.muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 2), .fretted(fret: 2, finger: 3), .fretted(fret: 2, finger: 4)],
                  notes: ["A", "C#", "E", "F#"]),

            // 9th Chords
            Chord(name: "C9", fullName: "C 9th", type: .ninth, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 2), .fretted(fret: 2, finger: 1), .fretted(fret: 3, finger: 3), .fretted(fret: 3, finger: 4), .fretted(fret: 3, finger: 4)],
                  notes: ["C", "E", "G", "Bb", "D"]),

            Chord(name: "D9", fullName: "D 9th", type: .ninth, root: "D",
                  fingering: [.fretted(fret: 5, finger: 1), .fretted(fret: 5, finger: 1), .fretted(fret: 5, finger: 1), .fretted(fret: 5, finger: 1), .fretted(fret: 5, finger: 1), .open],
                  notes: ["D", "F#", "A", "C", "E"]),

            Chord(name: "E9", fullName: "E 9th", type: .ninth, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 2), .open, .fretted(fret: 1, finger: 1), .fretted(fret: 2, finger: 4), .fretted(fret: 2, finger: 3)],
                  notes: ["E", "G#", "B", "D", "F#"]),

            // Power Chords
            Chord(name: "C5", fullName: "C Power Chord", type: .powerChord, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 1), .fretted(fret: 5, finger: 3), .fretted(fret: 5, finger: 4), .muted, .muted],
                  notes: ["C", "G"]),

            Chord(name: "D5", fullName: "D Power Chord", type: .powerChord, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 3, finger: 2), .muted],
                  notes: ["D", "A"]),

            Chord(name: "E5", fullName: "E Power Chord", type: .powerChord, root: "E",
                  fingering: [.open, .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 2), .muted, .muted, .muted],
                  notes: ["E", "B"]),

            Chord(name: "F5", fullName: "F Power Chord", type: .powerChord, root: "F",
                  fingering: [.fretted(fret: 1, finger: 1), .fretted(fret: 3, finger: 3), .fretted(fret: 3, finger: 4), .muted, .muted, .muted],
                  notes: ["F", "C"]),

            Chord(name: "G5", fullName: "G Power Chord", type: .powerChord, root: "G",
                  fingering: [.fretted(fret: 3, finger: 1), .fretted(fret: 5, finger: 3), .fretted(fret: 5, finger: 4), .muted, .muted, .muted],
                  notes: ["G", "D"]),

            Chord(name: "A5", fullName: "A Power Chord", type: .powerChord, root: "A",
                  fingering: [.muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 2, finger: 2), .muted, .muted],
                  notes: ["A", "E"]),

            // Diminished Chords
            Chord(name: "Cdim", fullName: "C Diminished", type: .diminished, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 2), .fretted(fret: 1, finger: 1), .fretted(fret: 2, finger: 1), .fretted(fret: 1, finger: 1), .muted],
                  notes: ["C", "Eb", "Gb"]),

            Chord(name: "Ddim", fullName: "D Diminished", type: .diminished, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 1, finger: 1), .open, .fretted(fret: 1, finger: 1)],
                  notes: ["D", "F", "Ab"]),

            Chord(name: "Edim", fullName: "E Diminished", type: .diminished, root: "E",
                  fingering: [.open, .fretted(fret: 1, finger: 1), .fretted(fret: 2, finger: 3), .open, .fretted(fret: 2, finger: 2), .open],
                  notes: ["E", "G", "Bb"]),

            // Augmented Chords
            Chord(name: "Caug", fullName: "C Augmented", type: .augmented, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 2), .fretted(fret: 2, finger: 1), .fretted(fret: 1, finger: 1), .fretted(fret: 1, finger: 1), .muted],
                  notes: ["C", "E", "G#"]),

            Chord(name: "Daug", fullName: "D Augmented", type: .augmented, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 3, finger: 2), .fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 1)],
                  notes: ["D", "F#", "A#"]),

            Chord(name: "Eaug", fullName: "E Augmented", type: .augmented, root: "E",
                  fingering: [.open, .fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2), .fretted(fret: 1, finger: 1), .open, .muted],
                  notes: ["E", "G#", "C"]),

            // Add9 Chords
            Chord(name: "Cadd9", fullName: "C add9", type: .add9, root: "C",
                  fingering: [.muted, .fretted(fret: 3, finger: 2), .fretted(fret: 2, finger: 1), .open, .fretted(fret: 3, finger: 4), .fretted(fret: 3, finger: 3)],
                  notes: ["C", "E", "G", "D"]),

            Chord(name: "Dadd9", fullName: "D add9", type: .add9, root: "D",
                  fingering: [.muted, .muted, .open, .fretted(fret: 2, finger: 1), .fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2)],
                  notes: ["D", "F#", "A", "E"]),

            Chord(name: "Gadd9", fullName: "G add9", type: .add9, root: "G",
                  fingering: [.fretted(fret: 3, finger: 2), .fretted(fret: 2, finger: 1), .open, .fretted(fret: 2, finger: 3), .open, .fretted(fret: 3, finger: 4)],
                  notes: ["G", "B", "D", "A"])
        ]
    }

    func filteredChords(type: ChordType?, root: String?, searchText: String) -> [Chord] {
        var filtered = chords

        if let type = type {
            filtered = filtered.filter { $0.type == type }
        }

        if let root = root, !root.isEmpty {
            filtered = filtered.filter { $0.root == root }
        }

        if !searchText.isEmpty {
            filtered = filtered.filter { chord in
                chord.name.localizedCaseInsensitiveContains(searchText) ||
                chord.fullName.localizedCaseInsensitiveContains(searchText)
            }
        }

        return filtered
    }
}