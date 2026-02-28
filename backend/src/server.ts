import express from 'express';
import cors from 'cors';
import { createSessionsRouter } from './routes/sessions.js';
import { createAgentsRouter } from './routes/agents.js';
import { createTeamsRouter } from './routes/teams.js';
import type { AgentManager } from './agent/agent-manager.js';
import type { AgentConfigRegistry } from './agent/agent-config.js';
import type { TeamOrchestrator } from './agent/team-orchestrator.js';

export function createApp(
  manager: AgentManager,
  agentRegistry: AgentConfigRegistry,
  teamOrchestrator: TeamOrchestrator,
): express.Application {
  const app = express();

  app.use(cors());
  app.use(express.json());

  // Health check
  app.get('/api/health', (_req, res) => {
    res.json({ status: 'ok', timestamp: Date.now() });
  });

  // REST API routes
  app.use('/api/sessions', createSessionsRouter(manager));
  app.use('/api/agents', createAgentsRouter(agentRegistry));
  app.use('/api/teams', createTeamsRouter(teamOrchestrator));

  return app;
}
