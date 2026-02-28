# Orchestration Dashboard

Real-time DevTools-style UI for launching, monitoring, and coordinating Claude agents.

## Architecture

- **Backend**: TypeScript/Node.js — Express + WebSocket (`ws`) wrapping `@anthropic-ai/claude-agent-sdk`
- **Frontend**: Flutter web — Riverpod state management, Freezed models, fl_chart

## Quick Start

```bash
./scripts/start.sh
```

Or start each part separately:

```bash
# Backend (port 3001)
cd backend && npm install && npm run dev

# Frontend (port 8080)
cd frontend && flutter pub get && flutter run -d chrome
```

## Backend

### Build & Run

```bash
cd backend
npm install          # Install dependencies
npm run dev          # Dev mode with hot reload (tsx watch)
npm run build        # Compile TypeScript
npm start            # Run compiled JS
npm test             # Run tests (vitest)
```

### Key Endpoints

- `GET  /api/health` — Health check
- `GET  /api/sessions` — List sessions
- `POST /api/sessions` — Launch session (JSON body: `{ prompt, model?, ... }`)
- `DELETE /api/sessions/:id` — Close session
- `GET  /api/agents` — List agent configs
- `POST /api/agents` — Create agent config
- `ws://localhost:3001/ws` — WebSocket for real-time streaming

### Environment Variables

- `PORT` — Server port (default: 3001)
- `ANTHROPIC_API_KEY` — Required for Claude Agent SDK

## Frontend

### Build & Run

```bash
cd frontend
flutter pub get                    # Install dependencies
dart run build_runner build        # Generate Freezed/JSON code
flutter run -d chrome              # Run in Chrome
flutter build web                  # Production build
flutter test                       # Run tests
```

### Code Generation

After modifying any `@freezed` model, regenerate:

```bash
cd frontend
dart run build_runner build --delete-conflicting-outputs
```

## Project Structure

```
orchestration-dashboard/
├── backend/src/
│   ├── index.ts              # Entry point
│   ├── server.ts             # Express app
│   ├── ws/                   # WebSocket server + protocol
│   ├── agent/                # Session runner, manager, team orchestrator
│   ├── hooks/                # SDK telemetry hooks
│   ├── routes/               # REST API routes
│   ├── types/                # TypeScript type definitions
│   └── mock/                 # Mock data generator
├── frontend/lib/
│   ├── main.dart             # Entry point
│   ├── app.dart              # MaterialApp + theme
│   ├── config.dart           # Backend URL config
│   ├── models/               # Freezed data models
│   ├── providers/            # Riverpod state providers
│   ├── screens/              # Page-level widgets
│   ├── widgets/              # Panel, chart, and common widgets
│   ├── services/             # WebSocket + REST clients
│   └── utils/                # Cost calculator, parsers
├── scripts/start.sh          # Combined launcher
└── CLAUDE.md                 # This file
```

## Conventions

- **Commits**: Conventional Commits format
- **Backend**: ESM modules, strict TypeScript
- **Frontend**: Effective Dart, Freezed sealed unions for type safety
- **Testing**: ATDD — acceptance tests first, then implement
