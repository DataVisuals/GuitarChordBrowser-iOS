import SwiftUI

struct ContentView: View {
    @StateObject private var chordLibrary = ChordLibrary()
    @State private var selectedChordType: ChordType? = nil
    @State private var selectedRoot: String? = nil
    @State private var searchText = ""
    @State private var selectedChord: Chord? = nil
    @State private var showingHelp = false

    private let rootNotes = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]

    private var filteredChords: [Chord] {
        chordLibrary.filteredChords(
            type: selectedChordType,
            root: selectedRoot,
            searchText: searchText
        )
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                headerView

                // Filters
                filterView

                // Chord Grid
                chordGridView
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarHidden(true)
        }
        .sheet(item: $selectedChord) { chord in
            ChordDetailView(chord: chord)
        }
        .sheet(isPresented: $showingHelp) {
            HelpView()
        }
    }

    private var headerView: some View {
        VStack(spacing: 12) {
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: "guitars")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)

                    Text("Guitar Chord Browser")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }

                Spacer()

                Button(action: { showingHelp = true }) {
                    Image(systemName: "questionmark.circle")
                        .font(.system(size: 22, weight: .medium))
                        .foregroundColor(.white)
                        .background(
                            Circle()
                                .fill(.white.opacity(0.2))
                                .frame(width: 36, height: 36)
                        )
                }
            }

            HStack(spacing: 4) {
                Image(systemName: "music.note")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.9))

                Text("Browse and learn guitar chord shapes")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))

                Spacer()

                Text("\(filteredChords.count) chords")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        Capsule()
                            .fill(.white.opacity(0.2))
                    )
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 20)
        .padding(.top, 20)
        .padding(.bottom, 24)
        .background(
            Color.theme.headerGradient
                .overlay(
                    // Add subtle pattern overlay
                    Image(systemName: "waveform")
                        .font(.system(size: 200))
                        .foregroundColor(.white.opacity(0.03))
                        .offset(x: 50, y: -10)
                )
        )
        .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
    }

    private var filterView: some View {
        VStack(spacing: 16) {
            // Enhanced search bar
            HStack(spacing: 12) {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(Color.theme.secondary)
                        .font(.system(size: 16, weight: .medium))

                    TextField("Search chords (e.g., Am, C7, Dsus4)", text: $searchText)
                        .textFieldStyle(PlainTextFieldStyle())

                    if !searchText.isEmpty {
                        Button(action: { searchText = "" }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.secondary)
                                .font(.system(size: 16))
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.theme.cardBackground)
                        .shadow(color: .black.opacity(0.08), radius: 2, x: 0, y: 1)
                )
            }

            // Enhanced filter buttons
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    // Chord type filter
                    Menu {
                        Button(action: { selectedChordType = nil }) {
                            HStack {
                                Image(systemName: "music.note.list")
                                Text("All Types")
                            }
                        }

                        ForEach(ChordType.allCases, id: \.self) { type in
                            Button(action: { selectedChordType = type }) {
                                HStack {
                                    Image(systemName: type.icon)
                                        .foregroundColor(Color.theme.colorForChordType(type))
                                    Text(type.displayName)
                                }
                            }
                        }
                    } label: {
                        HStack(spacing: 6) {
                            if let selectedType = selectedChordType {
                                Image(systemName: selectedType.icon)
                                    .foregroundColor(Color.theme.colorForChordType(selectedType))
                            } else {
                                Image(systemName: "slider.horizontal.3")
                                    .foregroundColor(.secondary)
                            }

                            Text(selectedChordType?.displayName ?? "Type")
                                .fontWeight(.medium)

                            Image(systemName: "chevron.down")
                                .font(.system(size: 12, weight: .medium))
                        }
                        .foregroundColor(.primary)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(selectedChordType != nil ? Color.theme.colorForChordType(selectedChordType!).opacity(0.1) : Color.theme.cardBackground)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(selectedChordType != nil ? Color.theme.colorForChordType(selectedChordType!) : Color.clear, lineWidth: 1)
                                )
                        )
                    }

                    // Root note filter
                    Menu {
                        Button(action: { selectedRoot = nil }) {
                            HStack {
                                Image(systemName: "music.note")
                                Text("All Notes")
                            }
                        }

                        ForEach(rootNotes, id: \.self) { note in
                            Button(action: { selectedRoot = note }) {
                                HStack {
                                    Image(systemName: "music.note")
                                    Text(note)
                                }
                            }
                        }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "music.note")
                                .foregroundColor(selectedRoot != nil ? .orange : .secondary)

                            Text(selectedRoot ?? "Root")
                                .fontWeight(.medium)

                            Image(systemName: "chevron.down")
                                .font(.system(size: 12, weight: .medium))
                        }
                        .foregroundColor(.primary)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(selectedRoot != nil ? Color.orange.opacity(0.1) : Color.theme.cardBackground)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(selectedRoot != nil ? Color.orange : Color.clear, lineWidth: 1)
                                )
                        )
                    }

                    // Clear filters button
                    if selectedChordType != nil || selectedRoot != nil || !searchText.isEmpty {
                        Button(action: {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                selectedChordType = nil
                                selectedRoot = nil
                                searchText = ""
                            }
                        }) {
                            HStack(spacing: 4) {
                                Image(systemName: "xmark.circle")
                                Text("Clear")
                            }
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.red)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color.red.opacity(0.1))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(Color.red.opacity(0.3), lineWidth: 1)
                                    )
                            )
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical)
        .background(Color.theme.groupedBackground)
    }

    private var chordGridView: some View {
        ScrollView {
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 16) {
                ForEach(filteredChords) { chord in
                    ChordCardView(chord: chord)
                        .onTapGesture {
                            selectedChord = chord
                        }
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 16)
        }
    }
}

struct ChordDetailView: View {
    let chord: Chord
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                // Large chord diagram
                ChordDiagramView(chord: chord, size: 200)

                VStack(spacing: 16) {
                    // Chord info
                    VStack(spacing: 8) {
                        Text(chord.name)
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Text(chord.fullName)
                            .font(.title2)
                            .foregroundColor(.secondary)

                        Text("Notes: \(chord.notes.joined(separator: ", "))")
                            .font(.headline)
                            .foregroundColor(.blue)
                    }

                    // Fingering instructions
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Fingering:")
                            .font(.headline)

                        ForEach(Array(chord.fingering.enumerated()), id: \.offset) { index, position in
                            HStack {
                                Text("String \(6 - index):")
                                    .frame(width: 80, alignment: .leading)

                                switch position {
                                case .open:
                                    Text("Open")
                                        .foregroundColor(.green)
                                case .muted:
                                    Text("Muted")
                                        .foregroundColor(.red)
                                case .fretted(let fret, let finger):
                                    Text("Fret \(fret), Finger \(finger)")
                                        .foregroundColor(.blue)
                                }
                            }
                            .font(.subheadline)
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Chord Details")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}