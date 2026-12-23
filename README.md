# Voxora

**See Your Voice. Shape Your Sound.**

Voxora is a voice training and visualization app: paint with your voice, practise pitch and breath, and play voice-controlled games.

## Features

| Section | What it does |
|---|---|
| **Home** | Greeting, shortcuts, voice tips and lesson progress |
| **Echo Studio** | Live voice painting with Dots, Ribbon and Sparkle brushes, colours and brush size |
| **Learn Mode** | Match the Pitch, Steady Tone and Breath Control exercises |
| **Play** | Voice Painting, Pitch Training and Steady Breath games with scores and replay |

## Tech Stack

- Flutter and Dart (frontend)
- Serverpod (backend)
- `record` for microphone input, `google_fonts` for typography

## Project Structure

```
voxora/
├── voxora_server/     # Serverpod backend
├── voxora_client/     # Generated Serverpod client
└── voxora_flutter/
    └── lib/
        ├── core/      # Theme and shared widgets
        └── features/  # home, studio, learn, game
```

## Getting Started

You need the Flutter SDK. `main.dart` initialises the Serverpod client at startup.

```bash
cd voxora/voxora_flutter
flutter pub get
flutter run -d chrome
```

Allow microphone access when asked.

## Design

Light lavender theme for Home, Studio and Learn. Pink scrapbook theme for Play.

## Integration Status

- [x] Frontend screens and navigation
- [x] Microphone input with a basic on-device pitch estimate
- [ ] ML audio analysis
- [ ] Backend storage (progress, scores, artwork)
- [ ] PNG export of artwork

Lesson progress is kept for the current session only.

## Team

| Role | Responsibility |
|---|---|
| Frontend | Flutter UI |
| Backend | Serverpod server and database |
| ML and Audio | Pitch and volume analysis |
