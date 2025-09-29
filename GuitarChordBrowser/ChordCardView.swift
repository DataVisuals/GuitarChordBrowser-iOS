import SwiftUI

struct ChordCardView: View {
    let chord: Chord

    var body: some View {
        VStack(spacing: 12) {
            // Header with chord name and type icon
            VStack(spacing: 6) {
                HStack(spacing: 8) {
                    Image(systemName: chord.type.icon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color.theme.colorForChordType(chord.type))

                    Text(chord.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)

                    Spacer()

                    // Difficulty indicator (based on chord complexity)
                    HStack(spacing: 2) {
                        ForEach(0..<difficultyLevel, id: \.self) { _ in
                            Circle()
                                .fill(Color.theme.colorForChordType(chord.type))
                                .frame(width: 4, height: 4)
                        }
                        ForEach(difficultyLevel..<5, id: \.self) { _ in
                            Circle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 4, height: 4)
                        }
                    }
                }

                Text(chord.fullName)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            // Chord diagram with enhanced styling
            ChordDiagramView(chord: chord, size: 100)

            // Notes with better styling
            HStack(spacing: 4) {
                Image(systemName: "music.note")
                    .font(.system(size: 10))
                    .foregroundColor(.secondary)

                Text(chord.notes.joined(separator: " • "))
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .fontWeight(.medium)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                Capsule()
                    .fill(Color.theme.colorForChordType(chord.type).opacity(0.1))
            )
        }
        .frame(minHeight: 200) // Ensure consistent height
        .padding(8)
        .background(
            Rectangle()
                .fill(Color.theme.cardBackground)
                .overlay(
                    Rectangle()
                        .stroke(Color.theme.colorForChordType(chord.type).opacity(0.3), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        )
        .contentShape(Rectangle())
        .scaleEffect(1.0)
        .animation(.easeInOut(duration: 0.1), value: false)
    }

    private var difficultyLevel: Int {
        // Calculate difficulty based on chord characteristics
        var difficulty = 1

        // Count fretted positions
        let frettedPositions = chord.fingering.compactMap { position in
            if case .fretted = position { return 1 }
            return nil
        }.count

        // Add difficulty for number of frets used
        difficulty += min(frettedPositions / 2, 2)

        // Add difficulty for chord type
        switch chord.type {
        case .major, .minor, .powerChord:
            difficulty += 0
        case .seventh, .suspended, .suspended2, .sixth:
            difficulty += 1
        case .majorSeventh, .minorSeventh, .ninth, .add9:
            difficulty += 2
        case .diminished, .augmented, .halfDiminished:
            difficulty += 3
        }

        return min(difficulty, 5)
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

    return ChordCardView(chord: sampleChord)
        .padding()
        .background(Color(.systemGroupedBackground))
}