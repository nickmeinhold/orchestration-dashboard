/** Augmented SDK message types for dashboard telemetry. */

export interface SessionConfig {
  sessionId: string;
  prompt: string;
  model?: string;
  allowedTools?: string[];
  permissionMode?: string;
  systemPrompt?: string;
  maxTurns?: number;
  maxBudgetUsd?: number;
  cwd?: string;
}

export interface SessionSummary {
  sessionId: string;
  status: 'running' | 'completed' | 'error' | 'interrupted';
  prompt: string;
  model?: string;
  startedAt: number;
  endedAt?: number;
  totalCost?: number;
  totalInputTokens?: number;
  totalOutputTokens?: number;
}

export interface AgentNode {
  id: string;
  name: string;
  parentId?: string;
  status: 'idle' | 'running' | 'completed' | 'error';
  model?: string;
  activeTool?: string;
  startedAt: number;
  endedAt?: number;
  children: AgentNode[];
}

export interface CostSnapshot {
  totalCost: number;
  inputTokens: number;
  outputTokens: number;
  cacheReadTokens: number;
  cacheWriteTokens: number;
  perModel: Record<string, { inputTokens: number; outputTokens: number; cost: number }>;
  history: Array<{ timestamp: number; cost: number }>;
}

export interface ToolCallRecord {
  id: string;
  agentId: string;
  toolName: string;
  input: unknown;
  output?: unknown;
  startedAt: number;
  endedAt?: number;
  status: 'running' | 'completed' | 'error';
  error?: string;
}

export interface TaskItem {
  id: string;
  title: string;
  status: 'pending' | 'in_progress' | 'completed' | 'failed';
  assignedAgent?: string;
  createdAt: number;
  updatedAt: number;
}

export interface RateLimitInfo {
  requestsRemaining?: number;
  requestsLimit?: number;
  tokensRemaining?: number;
  tokensLimit?: number;
  retryAfter?: number;
  timestamp: number;
}
