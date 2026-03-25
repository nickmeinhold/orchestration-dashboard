# Orchestration Dashboard

A real-time DevTools-style UI for launching, monitoring, and coordinating Claude agents. Think Chrome DevTools, but for agent workflows: you get a live message stream, a cost ticker, a tool call timeline, and a tree view of your agent hierarchy -- all updating over WebSocket as agents run.

**v0.1.0** -- early-stage experiment. The architecture is in place and the plumbing works, but expect rough edges.

## Why this exists

Running multi-agent workflows is opaque. You kick off a coordinator, it spawns subagents, they call tools, burn tokens, sometimes loop -- and you're staring at a terminal. This dashboard gives you eyes on the whole process: what each agent is doing, what it's costing, and where things are stuck.

## What it does

- **Launch agent sessions** with configurable prompts, models, tools, budgets, and turn limits
- **Stream messages in real time** -- every SDK event pushed over WebSocket as it happens
- **Track cost** -- input/output/cache-read/cache-write tokens, per-model breakdown, running cost chart
- **Visualize the agent tree** -- hierarchical view of coordinators and subagents, with active tool indicators
- **Tool call timeline** -- every tool invocation with inputs, outputs, duration, and error state
- **Task coordination** -- define task lists for multi-agent teams, watch assignments and completion
- **Rate limit monitoring** -- surface remaining requests/tokens and retry-after signals
- **Team orchestration** -- configure named teams of agents with a coordinator prompt, then launch them as a unit

## Architecture

```
┌─────────────────┐         WebSocket (ws://localhost:3001/ws)         ┌─────────────────┐
│                 │◄────────────────────────────────────────────────►  │                 │
│  Flutter Web    │         REST API (http://localhost:3001/api)       │  Node.js/Express│
│  (Riverpod)     │◄────────────────────────────────────────────────►  │  (TypeScript)   │
│                 │                                                    │                 │
└─────────────────┘                                                    └────────┬────────┘
                                                                                │
                                                                                │ query()
                                                                                ▼
                                                                       ┌────────────────┐
                                                                       │ Claude Agent SDK│
                                                                       │ (AsyncGenerator)│
                                                                       └────────────────┘
```

The backend wraps the `@anthropic-ai/claude-agent-sdk` `query()` call in a `SessionRunner` that consumes the async generator, accumulates state (cost, tool calls, agent tree), and emits events. A WebSocket server broadcasts those events to connected frontends using a typed frame protocol (`ServerFrame` / `ClientFrame`).

The frontend is a Flutter web app with Riverpod providers that subscribe to WebSocket frames and feed panel widgets: message stream, cost chart (fl_chart), agent tree, tool call list, task list, and rate limit display.

## Quick start

### Prerequisites

- Node.js 20+
- Flutter SDK (Dart 3.7+)
- An `ANTHROPIC_API_KEY` environment variable

### One command

```bash
./scripts/start.sh
```

This installs dependencies if needed, starts the backend on port 3001, waits for it, then launches the Flutter frontend on port 8080. `Ctrl+C` tears down both.

### Or start each side separately

```bash
# Backend
cd backend
npm install
npm run dev          # Dev mode with hot reload (tsx watch)

# Frontend (separate terminal)
cd frontend
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # Generate Freezed models
flutter run -d chrome
```

### Environment variables

| Variable | Required | Default | Description |
|---|---|---|---|
| `ANTHROPIC_API_KEY` | Yes | -- | API key for Claude Agent SDK |
| `PORT` | No | `3001` | Backend server port |

## API surface

### REST

| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/api/health` | Health check |
| `GET` | `/api/sessions` | List all sessions |
| `POST` | `/api/sessions` | Launch a new session |
| `DELETE` | `/api/sessions/:id` | Close a session |
| `GET` | `/api/agents` | List agent configs |
| `POST` | `/api/agents` | Create agent config |
| `POST` | `/api/teams` | Launch a team |

### WebSocket protocol

Connect to `ws://localhost:3001/ws`. All frames are JSON.

**Client -> Server:**
`launch_session`, `send_message`, `interrupt_session`, `stop_task`, `set_model`, `close_session`, `subscribe_session`, `unsubscribe_session`, `list_sessions`

**Server -> Client:**
`sdk_message`, `session_created`, `session_ended`, `session_list`, `agent_tree_update`, `cost_update`, `tool_call_update`, `task_update`, `rate_limit_update`, `error`, `heartbeat`

See `backend/src/ws/protocol.ts` for the full type definitions.

## Project structure

```
orchestration-dashboard/
├── backend/
│   ├── src/
│   │   ├── index.ts                    # Entry point
│   │   ├── server.ts                   # Express app setup
│   │   ├── agent/
│   │   │   ├── agent-manager.ts        # Session lifecycle management
│   │   │   ├── session-runner.ts       # Wraps SDK query(), emits events
│   │   │   ├── team-orchestrator.ts    # Multi-agent team coordination
│   │   │   └── agent-config.ts         # Agent config registry
│   │   ├── ws/
│   │   │   ├── websocket-server.ts     # WebSocket server + broadcast
│   │   │   └── protocol.ts            # Typed frame definitions
│   │   ├── routes/
│   │   │   ├── sessions.ts            # Session CRUD routes
│   │   │   ├── agents.ts              # Agent config routes
│   │   │   └── teams.ts              # Team launch routes
│   │   ├── types/messages.ts          # Shared type definitions
│   │   ├── hooks/telemetry-hooks.ts   # SDK telemetry hooks
│   │   └── mock/mock-session.ts       # Mock data for development
│   ├── package.json
│   └── tsconfig.json
├── frontend/
│   ├── lib/
│   │   ├── main.dart                  # Entry point
│   │   ├── app.dart                   # MaterialApp + theme
│   │   ├── config.dart                # Backend URL config
│   │   ├── models/                    # Freezed data models
│   │   ├── providers/                 # Riverpod state providers
│   │   ├── screens/                   # Dashboard + team config screens
│   │   ├── widgets/panels/            # Agent tree, message stream, cost,
│   │   │                              #   tool call, task list, rate limit
│   │   ├── services/                  # WebSocket + REST clients
│   │   └── utils/                     # Cost calculator, message parser,
│   │                                  #   tree builder
│   ├── pubspec.yaml
│   └── test/
├── scripts/start.sh                   # Combined launcher
├── .github/workflows/ci.yml           # CI: build + test both stacks
└── CLAUDE.md                          # AI assistant instructions
```

## Tech stack

### Backend
- **Runtime:** Node.js 20+, ESM modules
- **Framework:** Express 4.x with CORS
- **Language:** TypeScript 5.6 (strict mode)
- **WebSocket:** ws 8.x
- **Agent SDK:** @anthropic-ai/claude-agent-sdk 0.1.x
- **Testing:** Vitest

### Frontend
- **Framework:** Flutter (web target), Dart 3.7+
- **State management:** Riverpod 2.6 with code generation
- **Models:** Freezed 2.5 (sealed unions, JSON serialization)
- **Charts:** fl_chart 0.70
- **WebSocket:** web_socket_channel 3.x
- **Testing:** flutter_test + mocktail

## Development

```bash
# Backend tests
cd backend && npm test

# Frontend tests
cd frontend && flutter test

# Frontend code generation (after modifying @freezed models)
cd frontend && dart run build_runner build --delete-conflicting-outputs

# Backend lint
cd backend && npm run lint

# Frontend analysis
cd frontend && flutter analyze
```

CI runs on every push/PR to `main`: builds both stacks, runs tests with coverage (backend) and static analysis (frontend). Docs-only changes skip the expensive jobs.

## Current state and honest assessment

This is two commits old. The bones are solid -- typed WebSocket protocol, clean separation between session management and the SDK, Riverpod providers that mirror the backend event streams -- but:

- **No auth.** The API and WebSocket are wide open. Fine for local dev, not for anything shared.
- **Agent tree is shallow.** The `AgentNode` hierarchy is there, but subagent detection from SDK messages is basic. Real multi-agent trees need more work to populate correctly.
- **Cost tracking trusts the client model name.** If the SDK silently falls back to a different model, the pricing will be wrong.
- **Interruption is incomplete.** `SessionRunner.interrupt()` sets state but doesn't abort the underlying `query()` generator cleanly.
- **No persistence.** Everything lives in memory. Restart the backend, lose your sessions.
- **Frontend is functional, not polished.** The panels work, the data flows, but the UX hasn't had a design pass.

## Future directions

- **Persistent session storage** -- SQLite or similar, so you can review past runs
- **Deeper SDK integration** -- proper subagent lifecycle tracking, tool permission handling
- **Session replay** -- record and play back agent sessions for debugging
- **Cost alerts and budgets** -- hard stops when spend hits a threshold
- **Agent templates** -- save and share common agent configurations
- **Multi-user support** -- auth, per-user sessions, shared team dashboards
- **Export** -- dump session transcripts, cost reports, tool call logs

## License

Private / not yet licensed.
