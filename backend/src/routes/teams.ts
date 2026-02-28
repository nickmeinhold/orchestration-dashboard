import { Router } from 'express';
import type { TeamOrchestrator, TeamConfig } from '../agent/team-orchestrator.js';

export function createTeamsRouter(orchestrator: TeamOrchestrator): Router {
  const router = Router();
  const teamConfigs = new Map<string, TeamConfig>();

  router.get('/', (_req, res) => {
    res.json(Array.from(teamConfigs.entries()).map(([id, config]) => ({ id, ...config })));
  });

  router.post('/', (req, res) => {
    const config: TeamConfig = req.body;
    const id = `team_${Date.now()}`;
    teamConfigs.set(id, config);
    res.status(201).json({ id, ...config });
  });

  router.post('/:id/launch', async (req, res) => {
    const config = teamConfigs.get(req.params.id);
    if (!config) {
      res.status(404).json({ error: 'Team config not found' });
      return;
    }
    try {
      const sessionId = await orchestrator.launchTeam(config);
      res.json({ sessionId });
    } catch (err) {
      res.status(500).json({ error: err instanceof Error ? err.message : String(err) });
    }
  });

  router.delete('/:id', (req, res) => {
    const deleted = teamConfigs.delete(req.params.id);
    if (!deleted) {
      res.status(404).json({ error: 'Team config not found' });
      return;
    }
    res.json({ status: 'deleted' });
  });

  return router;
}
