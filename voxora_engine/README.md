# Voxora Backend

## 1. Project Overview

Voxora is the backend service for the VoiceTrail application. It is developed using Dart and Serverpod 4.2.0 and provides the server-side infrastructure required by the application.

The backend is responsible for handling client-server communication, authentication, API endpoints, database integration and server-side operations.

The project follows a modular backend architecture, separating authentication, API endpoints, generated protocols, web routes and database migrations.

It also includes a Flutter web application build integration through Serverpod's project configuration.

## 2. Features

- Server-side application built with Dart and Serverpod.
- Authentication endpoints for email identity and JWT token refresh.
- API endpoint architecture using Serverpod.
- Generated client-server communication protocols.
- Database migration support.
- Web server routes and application configuration.
- Integration testing support.
- Flutter web application build integration.
- Serverpod Cloud deployment support.

## 3. Tech Stack

| Technology | Version / Purpose |
|---|---|
| Dart | ^3.12.2 |
| Serverpod | 4.2.0 |
| Serverpod Auth IDP Server | 4.2.0 |
| Serverpod Cloud Storage | 4.2.0 |
| Serverpod Test | 4.2.0 |
| Dart Test | ^1.25.5 |
| Flutter | Frontend integration |
| YAML | Configuration and data models |
| Docker | Container-based services |
| Git & GitHub | Version control |

## 4. Backend Architecture

The backend follows a modular architecture:

1. **Client Layer:** The Flutter application communicates with the backend through generated Serverpod client protocols.
2. **API Layer:** Serverpod endpoints handle incoming client requests.
3. **Authentication Layer:** Authentication-related endpoints manage email identity and JWT refresh operations.
4. **Data Layer:** Database migrations maintain the database schema.
5. **Server Layer:** The Serverpod server manages application services, routes and backend execution.

## 5. Folder Structure

```text
voxora_server/
│
├── bin/
│   └── main.dart
│
├── config/
│   ├── development.yaml
│   ├── generator.yaml
│   ├── production.yaml
│   ├── staging.yaml
│   └── test.yaml
│
├── lib/
│   ├── server.dart
│   │
│   └── src/
│       ├── auth/
│       │   ├── email_idp_endpoint.dart
│       │   └── jwt_refresh_endpoint.dart
│       │
│       ├── generated/
│       │   ├── endpoints.dart
│       │   ├── protocol.dart
│       │   ├── protocol.yaml
│       │   ├── serverpod.dart
│       │   └── greetings/
│       │       └── greeting.dart
│       │
│       ├── greetings/
│       │   ├── greeting.spy.yaml
│       │   └── greeting_endpoint.dart
│       │
│       ├── web/
│       │   ├── routes/
│       │   │   ├── app_config_route.dart
│       │   │   └── root.dart
│       │   │
│       │   └── widgets/
│       │       └── built_with_serverpod_page.dart
│       │
│       ├── cache_busting.dart
│       └── practice_attempt.spy.yaml
│
├── migrations/
│   ├── migration_registry.txt
│   └── 20261219161420396/
│
├── test/
│   └── integration/
│       ├── greeting_endpoint_test.dart
│       └── test_tools/
│           └── serverpod_test_tools.dart
│
├── web/
│   ├── pages/
│   ├── static/
│   └── templates/
│
├── docker-compose.yaml
├── Dockerfile
├── pubspec.yaml
├── analysis_options.yaml
├── CHANGELOG.md
├── dart_test.yaml
└── README.md
```

### Important Directories and Files

| File / Directory | Purpose |
|---|---|
| `bin/main.dart` | Main backend entry point |
| `lib/server.dart` | Server initialization and configuration |
| `lib/src/auth/` | Authentication endpoints |
| `lib/src/greetings/` | Greeting endpoint and model definition |
| `lib/src/generated/` | Generated Serverpod protocol and endpoint files |
| `lib/src/web/` | Web routes and widgets |
| `migrations/` | Database schema migration files |
| `config/` | Development, testing and deployment configurations |
| `test/integration/` | Backend integration tests |
| `web/` | Static web assets and templates |
| `docker-compose.yaml` | Docker Compose service configuration |
| `Dockerfile` | Backend container build configuration |
| `pubspec.yaml` | Dart package dependencies and Serverpod configuration |

## 6. Prerequisites

Install the following before running the backend:

- Dart SDK 3.12.2 or compatible version.
- Flutter SDK for the companion Flutter application.
- Git.
- Docker Desktop if using the Docker Compose services configured for the project.
- Access to the required database configuration and credentials.

## 7. Installation and Setup

### Step 1: Clone the Repository

```powershell
git clone https://github.com/roshani553/VoiceTrail.git
```

### Step 2: Navigate to the Workspace

```powershell
cd VoiceTrail\voxora
```

### Step 3: Install Dependencies

```powershell
dart pub get
```

This installs the dependencies for the Dart workspace.

## 8. How to Run the Backend

Follow these steps to start the Voxora backend locally using Windows PowerShell.

### Step 1: Open the Backend Workspace

```powershell
cd "C:\Users\Sheetal\OneDrive\Desktop\first.py\VoiceTrail\voxora"
```

### Step 2: Install Dependencies

```powershell
dart pub get
```

### Step 3: Navigate to the Server

```powershell
cd voxora_server
```

### Step 4: Start Database Services

If the local database services are configured in Docker Compose, start them using:

```powershell
docker compose up -d
```

### Step 5: Start the Backend Server

```powershell
dart run bin/main.dart --apply-migrations
```

The `--apply-migrations` option applies pending database migrations during server startup.

The terminal displays the server startup logs. Keep this terminal open while developing.

### Stop the Backend

Press:

```text
Ctrl + C
```

To stop Docker Compose services when they are no longer needed:

```powershell
docker compose down
```

## 9. Database Configuration

Database configuration is managed through the Serverpod configuration files:

- `config/development.yaml`
- `config/test.yaml`
- `config/staging.yaml`
- `config/production.yaml`

Database credentials and other sensitive settings must be configured securely.

The migration files are maintained inside the `migrations/` directory.

Serverpod supports applying pending migrations during startup using:

```powershell
dart run bin/main.dart --apply-migrations
```

## 10. API Endpoints

The current backend source includes the following endpoint implementations:

| Endpoint File | Purpose |
|---|---|
| `email_idp_endpoint.dart` | Email identity-provider authentication |
| `jwt_refresh_endpoint.dart` | JWT token refresh |
| `greeting_endpoint.dart` | Greeting endpoint |

Generated endpoint registration and protocol definitions are maintained in:

`lib/src/generated/`

## 11. Authentication

Authentication-related backend functionality is organized inside:

```text
lib/src/auth/
├── email_idp_endpoint.dart
└── jwt_refresh_endpoint.dart
```

The project includes Serverpod Identity Provider Server dependencies for authentication functionality.

## 12. Testing

Integration tests are located inside:

```text
test/integration/
```

Run the backend tests from the `voxora_server` directory:

```powershell
dart test
```

The integration test suite includes:

- `greeting_endpoint_test.dart`

## 13. Troubleshooting

| Problem | Suggested Solution |
|---|---|
| Dependencies missing | Run `dart pub get` from the workspace root |
| Database connection error | Check database configuration and credentials |
| Docker command fails | Ensure Docker Desktop is running |
| Migration error | Check migration files and database schema |
| Server startup error | Check terminal logs and development configuration |
| Port already in use | Check whether another server process is using the configured port |

## 14. Development Guidelines

- Follow the existing modular backend structure.
- Keep authentication logic inside the authentication module.
- Maintain database schema changes through migrations.
- Do not manually modify generated Serverpod files.
- Keep credentials and API keys out of GitHub.
- Add integration tests for new backend functionality.

## 15. Repository Information

**Project:** Voxora Backend

**Parent Project:** VoiceTrail

**Framework:** Serverpod

**Language:** Dart

**Repository:** https://github.com/roshani553/VoiceTrail

**Backend Path:** `voxora/voxora_server`

---

*Voxora Backend — Server-side infrastructure for VoiceTrail.*
