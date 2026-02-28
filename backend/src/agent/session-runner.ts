import { query } from '@anthropic-ai/claude-agent-sdk';
import { v4 as uuidv4 } from 'uuid';
import { EventEmitter } from 'events';
import type { SessionConfig, CostSnapshot, AgentNode, ToolCallRecord, TaskItem, RateLimitInfo, SessionSummary } from '../types/messages.js';
import type { LaunchConfig } from '../ws/protocol.js';

// Model pricing per 1M tokens
const MODEL_PRICING: Record<string, { input: number; output: number }> = {
  'claude-opus-4-6': { input: 5.0, output: 25.0 },
  'claude-sonnet-4-6': { input: 3.0, output: 15.0 },
  'claude-haiku-4-5': { input: 1.0, output: 5.0 },
};

/**
 * Wraps a single Agent SDK query() call.
 * Consumes the AsyncGenerator, emits events for each message,
 * and maintains internal state (cost, agent tree, tool calls).
 */
export class SessionRunner extends EventEmitter {
  readonly sessionId: string;
  readonly config: SessionConfig;
  private status: 'running' | 'completed' | 'error' | 'interrupted' = 'running';
  private startedAt: number;
  private endedAt?: number;
  private abortController?: AbortController;

  // State accumulators
  private cost: CostSnapshot = {
    totalCost: 0,
    inputTokens: 0,
    outputTokens: 0,
    cacheReadTokens: 0,
    cacheWriteTokens: 0,
    perModel: {},
    history: [],
  };

  private agentTree: AgentNode;
  private toolCalls = new Map<string, ToolCallRecord>();
  private tasks: TaskItem[] = [];
  private rateLimit?: RateLimitInfo;
  private sdkSessionId?: string;

  constructor(launchConfig: LaunchConfig) {
    super();
    this.sessionId = uuidv4();
    this.startedAt = Date.now();
    this.config = {
      sessionId: this.sessionId,
      prompt: launchConfig.prompt,
      model: launchConfig.model,
      allowedTools: launchConfig.allowedTools,
      permissionMode: launchConfig.permissionMode,
      systemPrompt: launchConfig.systemPrompt,
      maxTurns: launchConfig.maxTurns,
      maxBudgetUsd: launchConfig.maxBudgetUsd,
      cwd: launchConfig.cwd,
    };

    // Initialize root agent node
    this.agentTree = {
      id: this.sessionId,
      name: 'main',
      status: 'running',
      model: launchConfig.model ?? 'claude-sonnet-4-6',
      startedAt: this.startedAt,
      children: [],
    };
  }

  /** Start consuming the query() async generator. */
  async run(): Promise<void> {
    try {
      const options: Record<string, unknown> = {};

      if (this.config.allowedTools?.length) {
        options.allowedTools = this.config.allowedTools;
      }
      if (this.config.permissionMode) {
        options.permissionMode = this.config.permissionMode;
      } else {
        // Default to dontAsk for non-interactive backend usage
        options.permissionMode = 'dontAsk';
      }
      if (this.config.systemPrompt) {
        options.systemPrompt = this.config.systemPrompt;
      }
      if (this.config.maxTurns) {
        options.maxTurns = this.config.maxTurns;
      }
      if (this.config.maxBudgetUsd) {
        options.maxBudgetUsd = this.config.maxBudgetUsd;
      }
      if (this.config.cwd) {
        options.cwd = this.config.cwd;
      }
      if (this.config.model) {
        options.model = this.config.model;
      }

      for await (const message of query({
        prompt: this.config.prompt,
        options: options as any,
      })) {
        this.processMessage(message);
      }

      this.status = 'completed';
      this.endedAt = Date.now();
      this.agentTree.status = 'completed';
      this.agentTree.endedAt = this.endedAt;
      this.emit('session_ended', { sessionId: this.sessionId, result: { status: 'completed' } });
    } catch (error) {
      this.status = 'error';
      this.endedAt = Date.now();
      this.agentTree.status = 'error';
      this.agentTree.endedAt = this.endedAt;
      const errMsg = error instanceof Error ? error.message : String(error);
      this.emit('error', { sessionId: this.sessionId, error: errMsg });
      this.emit('session_ended', { sessionId: this.sessionId, result: { status: 'error', error: errMsg } });
    }
  }

  /** Process a single SDK message and update internal state. */
  private processMessage(message: any): void {
    // Emit raw message to subscribers
    this.emit('sdk_message', { sessionId: this.sessionId, message, timestamp: Date.now() });

    // Capture session ID from init message
    if (message.type === 'system' && message.subtype === 'init') {
      this.sdkSessionId = message.session_id;
    }

    // Track usage/cost from assistant messages
    if (message.type === 'assistant' && message.usage) {
      this.updateCost(message.usage, this.config.model ?? 'claude-sonnet-4-6');
    }

    // Track result message usage
    if (message.type === 'result' && message.usage) {
      this.updateCost(message.usage, this.config.model ?? 'claude-sonnet-4-6');
    }

    // Detect tool use from assistant content blocks
    if (message.type === 'assistant' && Array.isArray(message.content)) {
      for (const block of message.content) {
        if (block.type === 'tool_use') {
          const toolCall: ToolCallRecord = {
            id: block.id ?? uuidv4(),
            agentId: this.sessionId,
            toolName: block.name,
            input: block.input,
            startedAt: Date.now(),
            status: 'running',
          };
          this.toolCalls.set(toolCall.id, toolCall);
          this.agentTree.activeTool = block.name;
          this.emit('tool_call_update', { sessionId: this.sessionId, toolCall });
          this.emit('agent_tree_update', { sessionId: this.sessionId, tree: this.agentTree });
        }
      }
    }

    // Detect tool results
    if (message.type === 'tool_result' || (message.type === 'user' && Array.isArray(message.content))) {
      const contents = Array.isArray(message.content) ? message.content : [message];
      for (const block of contents) {
        if (block.type === 'tool_result' && block.tool_use_id) {
          const toolCall = this.toolCalls.get(block.tool_use_id);
          if (toolCall) {
            toolCall.status = block.is_error ? 'error' : 'completed';
            toolCall.output = block.content;
            toolCall.endedAt = Date.now();
            if (block.is_error) toolCall.error = String(block.content);
            this.emit('tool_call_update', { sessionId: this.sessionId, toolCall });
          }
        }
      }
      this.agentTree.activeTool = undefined;
      this.emit('agent_tree_update', { sessionId: this.sessionId, tree: this.agentTree });
    }
  }

  /** Update cost accumulator from usage data. */
  private updateCost(usage: any, model: string): void {
    const inputTokens = usage.input_tokens ?? 0;
    const outputTokens = usage.output_tokens ?? 0;
    const cacheRead = usage.cache_read_input_tokens ?? 0;
    const cacheWrite = usage.cache_creation_input_tokens ?? 0;

    this.cost.inputTokens += inputTokens;
    this.cost.outputTokens += outputTokens;
    this.cost.cacheReadTokens += cacheRead;
    this.cost.cacheWriteTokens += cacheWrite;

    const pricing = MODEL_PRICING[model] ?? MODEL_PRICING['claude-sonnet-4-6'];
    const messageCost =
      (inputTokens / 1_000_000) * pricing.input +
      (outputTokens / 1_000_000) * pricing.output;

    this.cost.totalCost += messageCost;
    this.cost.history.push({ timestamp: Date.now(), cost: this.cost.totalCost });

    // Per-model tracking
    if (!this.cost.perModel[model]) {
      this.cost.perModel[model] = { inputTokens: 0, outputTokens: 0, cost: 0 };
    }
    this.cost.perModel[model].inputTokens += inputTokens;
    this.cost.perModel[model].outputTokens += outputTokens;
    this.cost.perModel[model].cost += messageCost;

    this.emit('cost_update', { sessionId: this.sessionId, cost: { ...this.cost } });
  }

  /** Get current session summary. */
  getSummary(): SessionSummary {
    return {
      sessionId: this.sessionId,
      status: this.status,
      prompt: this.config.prompt,
      model: this.config.model,
      startedAt: this.startedAt,
      endedAt: this.endedAt,
      totalCost: this.cost.totalCost,
      totalInputTokens: this.cost.inputTokens,
      totalOutputTokens: this.cost.outputTokens,
    };
  }

  getStatus(): string { return this.status; }
  getCost(): CostSnapshot { return { ...this.cost }; }
  getAgentTree(): AgentNode { return this.agentTree; }
  getToolCalls(): ToolCallRecord[] { return Array.from(this.toolCalls.values()); }
  getTasks(): TaskItem[] { return [...this.tasks]; }

  /** Interrupt the running session. */
  interrupt(): void {
    this.status = 'interrupted';
    this.endedAt = Date.now();
    this.agentTree.status = 'completed';
    this.agentTree.endedAt = this.endedAt;
    // Note: actual query() interruption requires ClaudeSDKClient; basic approach
    this.emit('session_ended', { sessionId: this.sessionId, result: { status: 'interrupted' } });
  }
}
