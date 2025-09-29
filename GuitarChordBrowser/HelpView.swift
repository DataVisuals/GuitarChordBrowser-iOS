import SwiftUI

struct HelpView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    headerSection

                    // Feature Sections
                    VStack(spacing: 20) {
                        searchAndFilterSection
                        chordCardsSection
                        chordDiagramSection
                        difficultySection
                        colorCodingSection
                        navigationSection
                    }
                    .padding(.horizontal)

                    // Footer
                    footerSection
                }
                .padding(.bottom, 32)
            }
            .background(Color.theme.groupedBackground)
            .navigationTitle("Help & Guide")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }

    private var headerSection: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                Image(systemName: "guitars")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(Color.theme.primary)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Guitar Chord Browser")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Your complete chord learning companion")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            Text("Learn 80+ guitar chords with interactive diagrams, color-coded types, and difficulty indicators.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.theme.cardBackground)
                .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
        )
        .padding(.horizontal)
    }

    private var searchAndFilterSection: some View {
        HelpSection(
            icon: "magnifyingglass",
            iconColor: Color.theme.secondary,
            title: "Search & Filter",
            description: "Find chords quickly with powerful search and filtering options."
        ) {
            VStack(spacing: 12) {
                HelpFeature(
                    icon: "textformat.123",
                    title: "Smart Search",
                    description: "Type chord names like 'Am', 'C7', 'Dsus4' to find specific chords instantly."
                )

                HelpFeature(
                    icon: "slider.horizontal.3",
                    title: "Chord Type Filter",
                    description: "Filter by chord types: Major, Minor, 7th, Power Chords, and more."
                )

                HelpFeature(
                    icon: "music.note",
                    title: "Root Note Filter",
                    description: "Filter by root notes including sharps and flats (C, C#, D, D#, etc.)."
                )

                HelpFeature(
                    icon: "xmark.circle",
                    title: "Clear Filters",
                    description: "Quickly reset all filters with the red 'Clear' button."
                )
            }
        }
    }

    private var chordCardsSection: some View {
        HelpSection(
            icon: "rectangle.on.rectangle",
            iconColor: .blue,
            title: "Interactive Chord Cards",
            description: "Each chord is displayed in a beautiful, informative card."
        ) {
            VStack(spacing: 12) {
                HelpFeature(
                    icon: "music.note.list",
                    title: "Chord Type Icons",
                    description: "Each chord type has a unique icon (7th = '7.circle', Power = 'bolt', etc.)."
                )

                HelpFeature(
                    icon: "paintbrush",
                    title: "Color Coding",
                    description: "Cards are color-coded by type with matching borders and highlights."
                )

                HelpFeature(
                    icon: "circle.dotted",
                    title: "Difficulty Indicators",
                    description: "See chord difficulty at a glance with 1-5 colored dots."
                )

                HelpFeature(
                    icon: "hand.tap",
                    title: "Tap for Details",
                    description: "Tap any chord card to see detailed fingering instructions."
                )
            }
        }
    }

    private var chordDiagramSection: some View {
        HelpSection(
            icon: "grid",
            iconColor: .orange,
            title: "Chord Diagrams",
            description: "Professional fretboard diagrams show exactly how to play each chord."
        ) {
            VStack(spacing: 12) {
                HelpFeature(
                    icon: "circle.fill",
                    title: "Finger Positions",
                    description: "Numbered dots show which finger to use on each fret."
                )

                HelpFeature(
                    icon: "o.circle",
                    title: "Open Strings",
                    description: "Green '○' symbols indicate strings to play open."
                )

                HelpFeature(
                    icon: "x.circle",
                    title: "Muted Strings",
                    description: "Red '✕' symbols show strings that should not be played."
                )

                HelpFeature(
                    icon: "line.3.horizontal",
                    title: "Fretboard Layout",
                    description: "Standard guitar fretboard layout with proper string spacing."
                )
            }
        }
    }

    private var difficultySection: some View {
        HelpSection(
            icon: "chart.bar.fill",
            iconColor: .purple,
            title: "Difficulty System",
            description: "Smart difficulty calculation helps you progress gradually."
        ) {
            VStack(spacing: 12) {
                DifficultyExample(level: 1, title: "Beginner", description: "Simple major/minor chords, power chords", color: .green)
                DifficultyExample(level: 2, title: "Easy", description: "Basic 7th chords, suspended chords", color: .blue)
                DifficultyExample(level: 3, title: "Intermediate", description: "Major/minor 7th, 6th chords", color: .orange)
                DifficultyExample(level: 4, title: "Advanced", description: "9th chords, add9 variations", color: .red)
                DifficultyExample(level: 5, title: "Expert", description: "Diminished, augmented, complex shapes", color: .purple)
            }
        }
    }

    private var colorCodingSection: some View {
        HelpSection(
            icon: "paintpalette",
            iconColor: .pink,
            title: "Color System",
            description: "Each chord type has its own color for easy identification."
        ) {
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                ColorCodeExample(type: .major, color: .blue, icon: "music.note")
                ColorCodeExample(type: .minor, color: .indigo, icon: "music.note.list")
                ColorCodeExample(type: .seventh, color: .purple, icon: "7.circle")
                ColorCodeExample(type: .powerChord, color: .black, icon: "bolt")
                ColorCodeExample(type: .suspended, color: .teal, icon: "s.circle")
                ColorCodeExample(type: .ninth, color: .orange, icon: "9.circle")
            }
        }
    }

    private var navigationSection: some View {
        HelpSection(
            icon: "map",
            iconColor: .green,
            title: "Navigation Tips",
            description: "Make the most of your chord learning experience."
        ) {
            VStack(spacing: 12) {
                HelpFeature(
                    icon: "scroll.horizontal",
                    title: "Horizontal Scrolling",
                    description: "Scroll horizontally through filter buttons for more options."
                )

                HelpFeature(
                    icon: "grid.fill",
                    title: "Adaptive Grid",
                    description: "Chord grid automatically adjusts to your screen size."
                )

                HelpFeature(
                    icon: "hand.draw",
                    title: "Gesture Support",
                    description: "Use standard iOS gestures - tap, scroll, and pinch to zoom in detail view."
                )

                HelpFeature(
                    icon: "iphone.and.arrow.forward",
                    title: "Responsive Design",
                    description: "Works perfectly on all iPhone and iPad screen sizes."
                )
            }
        }
    }

    private var footerSection: some View {
        VStack(spacing: 16) {
            Divider()
                .padding(.horizontal)

            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    Image(systemName: "music.note")
                        .foregroundColor(Color.theme.primary)
                    Text("Happy Playing!")
                        .font(.headline)
                        .fontWeight(.semibold)
                }

                Text("With 80+ chords across 14 different types, you have everything needed to master guitar chord progressions.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
        }
    }
}

struct HelpSection<Content: View>: View {
    let icon: String
    let iconColor: Color
    let title: String
    let description: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(iconColor)
                    .frame(width: 32, height: 32)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.title3)
                        .fontWeight(.bold)

                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            content
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.theme.cardBackground)
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        )
    }
}

struct HelpFeature: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(Color.theme.secondary)
                .frame(width: 20)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding(.horizontal, 8)
    }
}

struct DifficultyExample: View {
    let level: Int
    let title: String
    let description: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            HStack(spacing: 2) {
                ForEach(0..<level, id: \.self) { _ in
                    Circle()
                        .fill(color)
                        .frame(width: 6, height: 6)
                }
                ForEach(level..<5, id: \.self) { _ in
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 6, height: 6)
                }
            }
            .frame(width: 50)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(color)

                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding(.horizontal, 8)
    }
}

struct ColorCodeExample: View {
    let type: ChordType
    let color: Color
    let icon: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(color)
                .frame(width: 20)

            Text(type.displayName)
                .font(.caption)
                .fontWeight(.medium)

            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(color.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(color.opacity(0.3), lineWidth: 1)
                )
        )
    }
}

#Preview {
    HelpView()
}