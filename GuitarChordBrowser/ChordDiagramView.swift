import SwiftUI

struct ChordDiagramView: View {
    let chord: Chord
    let size: CGFloat

    private let stringSpacing: CGFloat
    private let fretSpacing: CGFloat
    private let dotRadius: CGFloat

    init(chord: Chord, size: CGFloat = 120) {
        self.chord = chord
        self.size = size
        self.stringSpacing = size * 0.16
        self.fretSpacing = size * 0.2
        self.dotRadius = size * 0.06
    }

    var body: some View {
        ZStack {
            // Background
            Rectangle()
                .fill(Color.clear)
                .frame(width: size + 20, height: size * 1.4)

            VStack(spacing: 0) {
                // Open/Muted indicators with absolute positioning
                ZStack {
                    ForEach(0..<6, id: \.self) { stringIndex in
                        let xPosition = (CGFloat(stringIndex) - 2.5) * stringSpacing
                        openMutedIndicator(for: stringIndex)
                            .offset(x: xPosition, y: 0)
                    }
                }
                .frame(height: 20)
                .padding(.bottom, 8)

                // Fretboard
                ZStack {
                    // Background for fretboard
                    Rectangle()
                        .fill(Color.theme.diagramBackground)
                        .frame(width: stringSpacing * 5 + 16, height: fretSpacing * 4 + 16)

                    // Strings (vertical lines)
                    HStack(spacing: stringSpacing) {
                        ForEach(0..<6, id: \.self) { _ in
                            Rectangle()
                                .fill(Color.theme.fretboard)
                                .frame(width: 2, height: fretSpacing * 4)
                        }
                    }

                    // Frets (horizontal lines)
                    VStack(spacing: fretSpacing) {
                        ForEach(0..<5, id: \.self) { fretIndex in
                            Rectangle()
                                .fill(Color.theme.fretboard)
                                .frame(width: stringSpacing * 5, height: fretIndex == 0 ? 4 : 2)
                        }
                    }

                    // Finger positions
                    fingerPositions
                }
                .frame(width: stringSpacing * 5 + 16, height: fretSpacing * 4 + 16)

                Spacer(minLength: 8)
            }
        }
        .frame(width: size + 20, height: size * 1.4)
        .clipShape(Rectangle()) // Prevent any overflow
    }

    @ViewBuilder
    private func openMutedIndicator(for stringIndex: Int) -> some View {
        let position = chord.fingering[stringIndex]

        switch position {
        case .open:
            Text("○")
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(Color.theme.openString)
        case .muted:
            Text("✕")
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(Color.theme.mutedString)
        case .fretted:
            Text("")
                .font(.system(size: 12))
        }
    }

    private var fingerPositions: some View {
        ZStack {
            ForEach(0..<6, id: \.self) { stringIndex in
                let position = chord.fingering[stringIndex]
                if case .fretted(let fret, let finger) = position {
                    // Calculate position relative to fretboard center
                    let xOffset = (CGFloat(stringIndex) - 2.5) * stringSpacing
                    let yOffset = (CGFloat(fret) - 2.5) * fretSpacing

                    ZStack {
                        Circle()
                            .fill(Color.theme.fingerDot)
                            .frame(width: dotRadius * 2.5, height: dotRadius * 2.5)
                            .shadow(color: .black.opacity(0.3), radius: 2, x: 0, y: 1)

                        Text("\(finger)")
                            .font(.system(size: dotRadius * 1.2, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .offset(x: xOffset, y: yOffset)
                }
            }
        }
    }
}

#Preview {
    let sampleChord = Chord(
        name: "C",
        fullName: "C Major",
        type: .major,
        root: "C",
        fingering: [.muted, .fretted(fret: 3, finger: 3), .fretted(fret: 2, finger: 2), .open, .fretted(fret: 1, finger: 1), .open],
        notes: ["C", "E", "G"]
    )

    return VStack {
        ChordDiagramView(chord: sampleChord, size: 120)
        ChordDiagramView(chord: sampleChord, size: 80)
    }
    .padding()
}