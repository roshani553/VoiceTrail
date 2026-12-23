# Voxora

**See Your Voice. Shape Your Sound.**

Voxora is a voice-powered visual experience platform that turns your voice into beautiful, real-time visual trails. Paint with your voice, practice pitch, and play voice-controlled games, all in a futuristic glassmorphism interface.

> Built for a hackathon by a team of three.

## Features

| Feature | Description |
|---|---|
| **Echo Studio** | Paint with your voice. Pitch drives vertical position and color, volume drives glow and thickness. Choose brushes (ribbons, dots, sparkles), pick palettes, and export your artwork as PNG. |
| **Learn Mode** | Follow target pitch trails and compare them with your live voice. Exercises: steady humming, question vs statement intonation, English word stress. |
| **Voice Game** | Breath Hold: hold a steady "aaaa". Scored on duration and steadiness, with a timer, progress bar and result screen. |

## Tech Stack

- **Frontend:** Flutter, Dart
- **Backend:** Serverpod
- **Audio / ML:** pitch and volume analysis (in progress)

## Team

| Role | Responsibility |
|---|---|
| Frontend | Flutter UI in `voxora_flutter` |
| Backend | Serverpod server in `voxora_server` |
| ML & Audio | Audio processing and pitch/volume extraction |

## Project Structure

```
voxora/
├── voxora_server/     # Serverpod backend
├── voxora_client/     # Generated Serverpod client
├── voxora_flutter/    # Flutter app
│   └── lib/
│       ├── core/
│       │   ├── theme/     # Colors and text styles
│       │   └── widgets/   # Shared UI components
│       └── features/      # home, studio, learn, game
└── README.md
```

## Design System

Dark navy canvas with electric blue and violet accents, glass cards, and soft glows. Visual inspiration: the Avenna Framer template.

| Role | Color |
|---|---|
| Background | `#060B1A` |
| Surface | `#0B1226` |
| Electric blue | `#2E6BFF` |
| Violet | `#8B5CF6` |
| Cyan | `#22D3EE` |
| Pink (high pitch) | `#E879F9` |

**Fonts:** Sora (headings), Inter (body), JetBrains Mono (numbers).

**Pitch-to-color mapping:** low pitch is blue, mid is violet, high is pink.

## Getting Started

### Run the frontend

The UI works with mock data, so the backend is not required.

```bash
cd voxora_flutter
flutter pub get
flutter run -d chrome
```

### Run the backend

Open the project in Serverpod App Studio and start the server.

## Progress

- [x] Project setup with Serverpod App Studio
- [x] Theme: colors and typography
- [ ] Shared components (glass card, gradient button, animated backdrop)
- [ ] App shell and navigation
- [ ] Home dashboard
- [ ] Echo Studio
- [ ] Voice Game
- [ ] Learn Mode
- [ ] Audio and ML integration
- [ ] Backend integration (sessions, artwork)

## Known Issues

**Windows: local database fails to start in App Studio**
If Serverpod's embedded Postgres crashes (`initdb exit -1073741819` or a missing `pg_control`), delete `voxora_server/.serverpod/development/pgdata`, install the Microsoft Visual C++ Redistributable (x64), restart, and try again. Docker is a more reliable alternative.

## License

TBD
## Current frontend status

- Home, Studio and Learn use a light lavender theme and Play uses a pink scrapbook theme. This replaces the dark design system described above.
- Studio, Learn and Play use the live microphone with a basic on-device pitch estimate. ML and backend integration are pending.
- Lesson progress is kept for the current session only. PNG export is not implemented.
- Run: `cd voxora_flutter && flutter pub get && flutter run -d chrome`
