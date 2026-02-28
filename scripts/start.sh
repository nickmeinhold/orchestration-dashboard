#!/usr/bin/env bash
# Single-command launcher for the Orchestration Dashboard.
# Starts the backend and frontend concurrently.

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKEND_DIR="$ROOT_DIR/backend"
FRONTEND_DIR="$ROOT_DIR/frontend"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Starting Orchestration Dashboard${NC}"
echo ""

# Check dependencies
if ! command -v node &>/dev/null; then
  echo -e "${RED}Error: Node.js is not installed${NC}"
  exit 1
fi

if ! command -v flutter &>/dev/null; then
  echo -e "${RED}Error: Flutter is not installed${NC}"
  exit 1
fi

# Install backend dependencies if needed
if [ ! -d "$BACKEND_DIR/node_modules" ]; then
  echo -e "${BLUE}Installing backend dependencies...${NC}"
  (cd "$BACKEND_DIR" && npm install)
fi

# Install frontend dependencies if needed
if [ ! -d "$FRONTEND_DIR/.dart_tool" ]; then
  echo -e "${BLUE}Installing frontend dependencies...${NC}"
  (cd "$FRONTEND_DIR" && flutter pub get)
fi

# Trap to kill both processes on exit
cleanup() {
  echo ""
  echo -e "${BLUE}Shutting down...${NC}"
  kill $BACKEND_PID 2>/dev/null || true
  kill $FLUTTER_PID 2>/dev/null || true
  wait
  echo -e "${GREEN}Done.${NC}"
}
trap cleanup EXIT INT TERM

# Start backend
echo -e "${GREEN}Starting backend (port 3001)...${NC}"
(cd "$BACKEND_DIR" && npm run dev) &
BACKEND_PID=$!

# Wait for backend to be ready
sleep 2

# Start frontend
echo -e "${GREEN}Starting frontend (port 8080)...${NC}"
(cd "$FRONTEND_DIR" && flutter run -d web-server --web-port=8080) &
FLUTTER_PID=$!

echo ""
echo -e "${GREEN}Dashboard is running:${NC}"
echo -e "  Backend:   ${BLUE}http://localhost:3001${NC}"
echo -e "  Frontend:  ${BLUE}http://localhost:8080${NC}"
echo -e "  WebSocket: ${BLUE}ws://localhost:3001/ws${NC}"
echo ""
echo "Press Ctrl+C to stop."

# Wait for either process to exit
wait
