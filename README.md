# Guitar Chord Browser iOS

A comprehensive iOS app for learning guitar chords with interactive diagrams, built with SwiftUI.

## Screenshots

<div align="center">
  <img src="screenshots/main-interface.png" alt="Main Interface" width="250"/>
  <img src="screenshots/search-filtering.png" alt="Search & Filtering" width="250"/>
  <img src="screenshots/chord-details.png" alt="Chord Details" width="250"/>
  <img src="screenshots/help-screen.png" alt="Help Screen" width="250"/>
</div>

*Main interface showing chord library, search & filtering capabilities, chord details view, and built-in help system*

## Features

### 🎸 Extensive Chord Library
- **80+ guitar chords** across 14 different types
- Major, Minor, 7th, Major 7th, Minor 7th chords
- Suspended (sus2, sus4), 6th, 9th, add9 chords
- Diminished, Augmented, and Power chords
- All 12 chromatic root notes (C, C#, D, D#, E, F, F#, G, G#, A, A#, B)

### 📱 Modern iOS Interface
- **SwiftUI-native design** with dark/light mode support
- **2-column responsive grid** optimized for all screen sizes
- **Professional color-coded system** for different chord types
- **Smooth animations** and intuitive gestures

### 🔍 Smart Search & Filtering
- **Real-time search** - type chord names like "Am", "C7", "Dsus4"
- **Filter by chord type** - Major, Minor, 7th, Power Chords, etc.
- **Filter by root note** - including sharps and flats
- **Clear filters** button for quick reset

### 🎯 Interactive Chord Diagrams
- **Professional fretboard layouts** with proper string spacing
- **Finger position indicators** with numbered dots
- **Open string markers** (green ○) and muted string markers (red ✕)
- **Perfect alignment** of all indicators with guitar strings

### 📊 Smart Features
- **Difficulty indicators** - 1-5 dot system based on chord complexity
- **Chord type icons** - unique SF Symbol for each chord family
- **Note display** - shows all notes in each chord
- **Detailed chord view** - tap any chord for fingering instructions

### 🎨 Visual Design
- **Color-coded chord types** - Blue for Major, Purple for 7th, etc.
- **Clean card layout** with consistent heights
- **Professional shadows** and subtle borders
- **Guitar-themed gradient header**

### 📚 Built-in Help System
- **Comprehensive help screen** explaining all features
- **Visual examples** of difficulty levels and color coding
- **Navigation tips** and usage instructions
- **Feature explanations** with icons and descriptions

## Requirements

- iOS 17.0+
- Xcode 15.0+
- SwiftUI

## Installation

1. Clone the repository
2. Open `GuitarChordBrowser.xcodeproj` in Xcode
3. Set your development team in Build Settings if needed
4. Build and run on simulator or device

## Architecture

### SwiftUI Views
- **ContentView**: Main interface with header, filters, and chord grid
- **ChordCardView**: Individual chord card with diagram and info
- **ChordDiagramView**: Custom fretboard diagram component
- **HelpView**: Comprehensive help and feature guide

### Data Model
- **ChordModel**: Defines chord data structures and library
- **ColorTheme**: Centralized color system with dark/light mode support
- **FingerPosition**: Enum for open, muted, and fretted positions

### Key Features
- **Responsive design** that adapts to all iPhone and iPad sizes
- **Accessibility support** with proper labels and color contrast
- **Performance optimized** with LazyVGrid for smooth scrolling
- **Memory efficient** chord diagram rendering

## Chord Data Structure

Each chord contains:
- Name and full display name
- Chord type classification
- Root note
- Fingering positions for all 6 strings
- Note array showing chord composition

## Contributing

This is a complete, self-contained iOS app. To add more chords:
1. Edit the `loadChords()` function in `ChordModel.swift`
2. Add new `Chord` objects with proper fingering data
3. Test the chord diagrams in the app

## License

Open source - feel free to use and modify for your own projects.

---

**Perfect for guitarists of all levels** - from beginners learning their first chords to advanced players exploring complex jazz harmonies!