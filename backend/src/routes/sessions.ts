import { Router } from 'express';
import type { AgentManager } from '../agent/agent-manager.js';

export function createSessionsRouter(manager: AgentManager): Router {
  const router = Router();

  /** List all sessions. */
  router.get('/', (_req, res) => {
    res.json(manager.listSessions());
  });

  /** Get a specific session. */
  router.get('/:id', (req, res) => {
    const session = manager.getSession(req.params.id);
    if (!session) {
      res.status(404).json({ error: 'Session not found' });
      return;
    }
    res.json({
      ...session.getSummary(),
      cost: session.getCost(),
      agentTree: session.getAgentTree(),
      toolCalls: session.getToolCalls(),
      tasks: session.getTasks(),
    });
  });

  /** Launch a new session via REST (alternative to WebSocket). */
  router.post('/', async (req, res) => {
    try {
      const sessionId = await manager.launchSession(req.body);
      const session = manager.getSession(sessionId);
      res.status(201).json(session!.getSummary());
    } catch (err) {
      res.status(500).json({ error: err instanceof Error ? err.message : String(err) });
    }
  });

  /** Close a session. */
  router.delete('/:id', (req, res) => {
    const closed = manager.closeSession(req.params.id);
    if (!closed) {
      res.status(404).json({ error: 'Session not found' });
      return;
    }
    res.json({ status: 'closed' });
  });

  /** Interrupt a session. */
  router.post('/:id/interrupt', (req, res) => {
    const interrupted = manager.interruptSession(req.params.id);
    if (!interrupted) {
      res.status(404).json({ error: 'Session not found or not running' });
      return;
    }
    res.json({ status: 'interrupted' });
  });

  return router;
}
