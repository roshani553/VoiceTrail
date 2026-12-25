# Voxora

**See Your Voice. Shape Your Sound.**

Voxora is a voice training and visualization app: paint with your voice, practise with target trails, play a breath game and get speech tips.

## Features

| Section | What it does |
|---|---|
| Home | Shortcuts, voice stats, learning progress and recent sessions (sample data) |
| Studio | Paint with your voice |
| Learn | Match target trails |
| Play | Breath Hold game |
| Analyze | Speech scores and tips |

## Tech Stack
- Flutter and Dart (frontend)
- Serverpod (backend)

## Project Structure
```
voxora/
├── voxora_server/     # Serverpod backend
├── voxora_client/     # Generated Serverpod client
└── voxora_flutter/
    └── lib/
        └── voxora/    # Theme, app shell and screens
```

## Getting Started
You need the Flutter SDK.

```bash
cd voxora/voxora_flutter
flutter pub get
flutter run -d chrome
```

## Design
Dark navy theme with blue-to-purple gradients and cyan accents.

## Integration Status
- [x] Frontend screens and navigation
- [ ] Real voice measurements on Home
- [ ] ML audio analysis
- [ ] Frontend connected to backend
- [ ] PNG export of artwork

## Team

| Role | Responsibility |
|---|---|
| Frontend | Flutter UI |
| Backend | Serverpod server and database |
| ML and Audio | Pitch and volume analysis |
