# Voxora

**See Your Voice. Shape Your Sound.**

Voxora is a voice training and visualization app built with Flutter and Serverpod.

> **Current status:** this is a frontend prototype. Voice input is simulated and progress figures are sample data.

## Features

| Section | What it does |
|---|---|
| **Home** | Pitch, volume, stability, sessions, minutes, streak, learning progress and recent sessions (all sample data) |
| **Studio** | Voice painting with Wave, Glow and Pulse brushes, four colours and live meters (demo audio) |
| **Learn** | Steady Note, Pitch Glide and Wave Pattern practice (demo voice) |
| **Play** | Breath Hold game with timer and score (demo timer) |
| **Analyze** | Free Talk, Presentation and Interview modes with a recording screen (microphone not connected yet) |

## Tech Stack
- **Frontend:** Flutter and Dart
- **Backend:** Serverpod

## Project Structure

```
voxora/
├── .github/workflows/   # Analyze, format, test and deploy workflows
├── voxora_client/       # Generated Serverpod client
├── voxora_flutter/      # Flutter app
│   ├── assets/
│   ├── lib/
│   │   └── voxora/      # Theme, app shell and screens
│   ├── test/
│   └── android/ ios/ web/ windows/ macos/ linux/
├── voxora_server/       # Serverpod backend
│   ├── bin/
│   ├── config/
│   ├── lib/
│   ├── migrations/
│   ├── test/
│   └── docker-compose.yaml
└── pubspec.yaml
```

## Getting Started

You need the Flutter SDK.

```bash
cd voxora/voxora_flutter
flutter pub get
flutter run -d chrome
```

## Design
Dark navy theme with blue-to-purple gradients and cyan accents. The Play screen uses a cream and pink card.

## Roadmap
- [x] Frontend screens and navigation
- [ ] Microphone input
- [ ] ML audio analysis and speech scores
- [ ] Connect frontend to backend
- [ ] Save progress and artwork

## Team

| Role | Responsibility |
|---|---|
| Frontend | Flutter UI |
| Backend | Serverpod server and database |
| ML and Audio | Pitch and volume analysis |
