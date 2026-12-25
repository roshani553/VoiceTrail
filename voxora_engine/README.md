
Update the existing README.md of my Voxora backend using the following requirements.

My backend is located at:
`VoiceTrail/voxora/voxora_server`

My existing README currently contains placeholder sections such as TODO, Features, Getting Started, Usage and Additional Information. Replace these placeholders with complete backend documentation.

## Project Overview

**Voxora** is the backend service for the VoiceTrail application, built using Dart and Serverpod.

It provides the server-side foundation for the application, including authentication, API endpoints, data management and backend services required by the client application.

The backend is organized to support communication between the application and server, manage user authentication, and handle application data through Serverpod.

The project includes authentication endpoints, generated API protocols, database migration files and integration tests.

## Tech Stack

| Technology | Purpose |
|---|---|
| Dart | Backend programming language |
| Serverpod 4.2.0 | Backend framework and API infrastructure |
| PostgreSQL | Database, subject to project configuration |
| Serverpod Auth IDP | Identity and authentication services |
| Serverpod Cloud Storage | Cloud storage integration |
| Docker | Local development services |
| YAML | Server and database configuration |
| Git & GitHub | Version control and collaboration |

### Development Environment

- Dart SDK: `^3.12.2`
- Serverpod: `4.2.0`
- Serverpod Auth IDP Server: `4.2.0`
- Serverpod Cloud Storage: `4.2.0`

## 3. Folder Structure

Include this actual backend structure:

```text
voxora_server/
├── bin/
│   └── main.dart
├── config/
│   ├── development.yaml
│   ├── generator.yaml
│   ├── production.yaml
│   ├── staging.yaml
│   └── test.yaml
├── lib/
│   ├── server.dart
│   └── src/
│       ├── auth/
│       │   ├── email_idp_endpoint.dart
│       │   └── jwt_refresh_endpoint.dart
│       ├── generated/
│       │   ├── endpoints.dart
│       │   ├── protocol.dart
│       │   ├── protocol.yaml
│       │   ├── serverpod.dart
│       │   └── greetings/
│       │       └── greeting.dart
│       ├── greetings/
│       │   ├── greeting.spy.yaml
│       │   └── greeting_endpoint.dart
│       ├── web/
│       │   ├── routes/
│       │   │   ├── app_config_route.dart
│       │   │   └── root.dart
│       │   └── widgets/
│       │       └── built_with_serverpod_page.dart
│       ├── cache_busting.dart
│       └── practice_attempt.spy.yaml
├── migrations/
├── test/
│   └── integration/
├── web/
├── docker-compose.yaml
├── Dockerfile
├── pubspec.yaml
└── README.md
```

Explain the purpose of the important folders and files.

## 4. How to Run Backend

Include these Windows PowerShell commands:

```powershell
# Navigate to workspace root
cd "C:\Users\Sheetal\OneDrive\Desktop\first.py\VoiceTrail\voxora"

# Install dependencies
dart pub get

# Navigate to backend
cd voxora_server

# Start database services
docker compose up -d

# Start backend server
dart run bin/main.dart
```

Verify these commands against the actual project configuration. Correct them if needed.

Also explain how to verify successful startup and how to stop the server.

## 5. Database Configuration
Explain database setup, credentials configuration and migrations using the actual project files.

## 6. API Endpoints
Document only endpoints that actually exist in the source code.

## 7. Testing
Include the exact backend test commands.

## 8. Troubleshooting
Include common startup and database errors.

## 9. GitHub Update
Open the existing GitHub repository:
https://github.com/roshani553/VoiceTrail

Navigate to `voxora/voxora_server/README.md` and update it directly.

Preserve all backend source code. Do not modify unrelated files.

Show me the final README changes before committing them.

IMPORTANT: Do not invent features, endpoints, database configuration or successful run status. Inspect the actual project files first and document only verified information.
