import SwiftUI

extension Color {
    static let theme = ColorTheme()
}

struct ColorTheme {
    // Primary colors - using system colors directly
    let primary = Color.blue
    let secondary = Color.purple
    let accent = Color.orange

    // Background colors - using system colors
    let background = Color(.systemBackground)
    let cardBackground = Color(.secondarySystemBackground)
    let groupedBackground = Color(.systemGroupedBackground)

    // Text colors - using system colors
    let primaryText = Color.primary
    let secondaryText = Color.secondary

    // Chord diagram colors
    let fretboard = Color.primary // Adapts to dark/light mode
    let fingerDot = Color.blue
    let openString = Color.green
    let mutedString = Color.red
    let diagramBackground = Color(.secondarySystemBackground) // Adapts to dark/light mode

    // Guitar-themed gradient
    let headerGradient = LinearGradient(
        colors: [Color(.systemBlue), Color(.systemPurple), Color(.systemIndigo)],
        startPoint: .leading,
        endPoint: .trailing
    )

    // Chord type specific colors
    func colorForChordType(_ type: ChordType) -> Color {
        switch type {
        case .major:
            return .blue
        case .minor:
            return .indigo
        case .seventh:
            return .purple
        case .majorSeventh:
            return .pink
        case .minorSeventh:
            return .mint
        case .suspended, .suspended2:
            return .teal
        case .sixth:
            return .cyan
        case .ninth:
            return .orange
        case .diminished:
            return .red
        case .augmented:
            return .yellow
        case .powerChord:
            return .black
        case .halfDiminished:
            return .brown
        case .add9:
            return .green
        }
    }
}

// SF Symbols for chord types
extension ChordType {
    var icon: String {
        switch self {
        case .major:
            return "music.note"
        case .minor:
            return "music.note.list"
        case .seventh:
            return "7.circle"
        case .majorSeventh:
            return "7.circle.fill"
        case .minorSeventh:
            return "m.circle"
        case .suspended, .suspended2:
            return "s.circle"
        case .sixth:
            return "6.circle"
        case .ninth:
            return "9.circle"
        case .diminished:
            return "minus.circle"
        case .augmented:
            return "plus.circle"
        case .powerChord:
            return "bolt"
        case .halfDiminished:
            return "minus.circle.fill"
        case .add9:
            return "9.circle.fill"
        }
    }
}