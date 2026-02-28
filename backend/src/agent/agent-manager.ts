import { SessionRunner } from './session-runner.js';
import type { LaunchConfig } from '../ws/protocol.js';
import type { SessionSummary } from '../types/messages.js';

/**
 * Registry of concurrent SessionRunners.
 * Handles launch, list, close, and event forwarding.
 */
export class AgentManager {
  private sessions = new Map<string, SessionRunner>();
  private onEvent?: (event: string, data: any) => void;

  constructor(onEvent?: (event: string, data: any) => void) {
    this.onEvent = onEvent;
  }

  /** Launch a new agent session. Returns the session ID. */
  async launchSession(config: LaunchConfig): Promise<string> {
    const runner = new SessionRunner(config);

    // Forward all events
    const events = ['sdk_message', 'session_ended', 'cost_update', 'agent_tree_update', 'tool_call_update', 'task_update', 'rate_limit_update', 'error'];
    for (const event of events) {
      runner.on(event, (data) => this.onEvent?.(event, data));
    }

    this.sessions.set(runner.sessionId, runner);

    // Start the session in the background (don't await -- it runs until complete)
    runner.run().catch((err) => {
      console.error(`Session ${runner.sessionId} failed:`, err);
    });

    return runner.sessionId;
  }

  /** Get a session runner by ID. */
  getSession(sessionId: string): SessionRunner | undefined {
    return this.sessions.get(sessionId);
  }

  /** List all session summaries. */
  listSessions(): SessionSummary[] {
    return Array.from(this.sessions.values()).map((s) => s.getSummary());
  }

  /** Close/remove a session. */
  closeSession(sessionId: string): boolean {
    const runner = this.sessions.get(sessionId);
    if (!runner) return false;
    if (runner.getStatus() === 'running') {
      runner.interrupt();
    }
    this.sessions.delete(sessionId);
    return true;
  }

  /** Interrupt a running session. */
  interruptSession(sessionId: string): boolean {
    const runner = this.sessions.get(sessionId);
    if (!runner || runner.getStatus() !== 'running') return false;
    runner.interrupt();
    return true;
  }
}
