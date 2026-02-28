import http from 'http';
import { createApp } from './server.js';
import { AgentManager } from './agent/agent-manager.js';
import { AgentConfigRegistry } from './agent/agent-config.js';
import { TeamOrchestrator } from './agent/team-orchestrator.js';
import { DashboardWebSocketServer } from './ws/websocket-server.js';

const PORT = parseInt(process.env.PORT ?? '3001', 10);

// Initialize core components
const agentRegistry = new AgentConfigRegistry();

// Create AgentManager with event forwarding to WebSocket
let wsServer: DashboardWebSocketServer;

const manager = new AgentManager((event, data) => {
  if (!wsServer) return;
  const sessionId = data.sessionId;
  if (!sessionId) return;

  switch (event) {
    case 'sdk_message':
      wsServer.sendToSubscribers(sessionId, {
        type: 'sdk_message',
        sessionId,
        message: data.message,
        timestamp: data.timestamp,
      });
      break;
    case 'session_ended':
      wsServer.sendToSubscribers(sessionId, {
        type: 'session_ended',
        sessionId,
        result: data.result,
        timestamp: Date.now(),
      });
      break;
    case 'cost_update':
      wsServer.sendToSubscribers(sessionId, {
        type: 'cost_update',
        sessionId,
        cost: data.cost,
        timestamp: Date.now(),
      });
      break;
    case 'agent_tree_update':
      wsServer.sendToSubscribers(sessionId, {
        type: 'agent_tree_update',
        sessionId,
        tree: data.tree,
        timestamp: Date.now(),
      });
      break;
    case 'tool_call_update':
      wsServer.sendToSubscribers(sessionId, {
        type: 'tool_call_update',
        sessionId,
        toolCall: data.toolCall,
        timestamp: Date.now(),
      });
      break;
    case 'task_update':
      wsServer.sendToSubscribers(sessionId, {
        type: 'task_update',
        sessionId,
        tasks: data.tasks,
        timestamp: Date.now(),
      });
      break;
    case 'rate_limit_update':
      wsServer.sendToSubscribers(sessionId, {
        type: 'rate_limit_update',
        sessionId,
        rateLimit: data.rateLimit,
        timestamp: Date.now(),
      });
      break;
    case 'error':
      wsServer.sendToSubscribers(sessionId, {
        type: 'error',
        code: 'SESSION_ERROR',
        message: data.error,
        timestamp: Date.now(),
      });
      break;
  }
});

const teamOrchestrator = new TeamOrchestrator(manager);

// Create Express app and HTTP server
const app = createApp(manager, agentRegistry, teamOrchestrator);
const server = http.createServer(app);

// Create WebSocket server
wsServer = new DashboardWebSocketServer(server, manager);

// Start server
server.listen(PORT, () => {
  console.log(`Orchestration Dashboard Backend`);
  console.log(`   HTTP:  http://localhost:${PORT}`);
  console.log(`   WS:    ws://localhost:${PORT}/ws`);
  console.log(`   API:   http://localhost:${PORT}/api/health`);
});

// Graceful shutdown
process.on('SIGTERM', () => {
  console.log('Shutting down...');
  wsServer.close();
  server.close();
  process.exit(0);
});

process.on('SIGINT', () => {
  console.log('Shutting down...');
  wsServer.close();
  server.close();
  process.exit(0);
});
