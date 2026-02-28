import type { SessionConfig, SessionSummary, AgentNode, CostSnapshot } from '../types/messages.js';

/** Server -> Client frames */
export type ServerFrame =
  | { type: 'sdk_message'; sessionId: string; message: unknown; timestamp: number }
  | { type: 'session_created'; sessionId: string; config: SessionConfig; timestamp: number }
  | { type: 'session_ended'; sessionId: string; result: unknown; timestamp: number }
  | { type: 'session_list'; sessions: SessionSummary[]; timestamp: number }
  | { type: 'agent_tree_update'; sessionId: string; tree: AgentNode; timestamp: number }
  | { type: 'cost_update'; sessionId: string; cost: CostSnapshot; timestamp: number }
  | { type: 'tool_call_update'; sessionId: string; toolCall: import('../types/messages.js').ToolCallRecord; timestamp: number }
  | { type: 'task_update'; sessionId: string; tasks: import('../types/messages.js').TaskItem[]; timestamp: number }
  | { type: 'rate_limit_update'; sessionId: string; rateLimit: import('../types/messages.js').RateLimitInfo; timestamp: number }
  | { type: 'error'; code: string; message: string; timestamp: number }
  | { type: 'heartbeat'; timestamp: number };

/** Client -> Server frames */
export type ClientFrame =
  | { type: 'launch_session'; config: LaunchConfig }
  | { type: 'send_message'; sessionId: string; message: string }
  | { type: 'interrupt_session'; sessionId: string }
  | { type: 'stop_task'; sessionId: string; taskId: string }
  | { type: 'set_model'; sessionId: string; model: string }
  | { type: 'close_session'; sessionId: string }
  | { type: 'subscribe_session'; sessionId: string }
  | { type: 'unsubscribe_session'; sessionId: string }
  | { type: 'list_sessions' };

export interface LaunchConfig {
  prompt: string;
  model?: string;
  allowedTools?: string[];
  permissionMode?: string;
  systemPrompt?: string;
  maxTurns?: number;
  maxBudgetUsd?: number;
  cwd?: string;
  agents?: Record<string, AgentDefinitionConfig>;
}

export interface AgentDefinitionConfig {
  description: string;
  prompt: string;
  tools?: string[];
  model?: string;
}

export function createServerFrame(frame: ServerFrame): string {
  return JSON.stringify(frame);
}

export function parseClientFrame(data: string): ClientFrame | null {
  try {
    return JSON.parse(data) as ClientFrame;
  } catch {
    return null;
  }
}
