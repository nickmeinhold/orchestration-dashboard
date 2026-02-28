import { Router } from 'express';
import type { AgentConfigRegistry } from '../agent/agent-config.js';

export function createAgentsRouter(registry: AgentConfigRegistry): Router {
  const router = Router();

  router.get('/', (_req, res) => {
    res.json(registry.list());
  });

  router.get('/:name', (req, res) => {
    const config = registry.get(req.params.name);
    if (!config) {
      res.status(404).json({ error: 'Agent config not found' });
      return;
    }
    res.json({ name: req.params.name, config });
  });

  router.post('/', (req, res) => {
    const { name, ...config } = req.body;
    if (!name) {
      res.status(400).json({ error: 'Name is required' });
      return;
    }
    registry.register(name, config);
    res.status(201).json({ name, config });
  });

  router.put('/:name', (req, res) => {
    registry.register(req.params.name, req.body);
    res.json({ name: req.params.name, config: req.body });
  });

  router.delete('/:name', (req, res) => {
    const deleted = registry.delete(req.params.name);
    if (!deleted) {
      res.status(404).json({ error: 'Agent config not found' });
      return;
    }
    res.json({ status: 'deleted' });
  });

  return router;
}
