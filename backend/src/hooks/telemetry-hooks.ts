/**
 * Telemetry hook callbacks for the Agent SDK.
 * These can be passed to query() options.hooks to capture
 * subagent lifecycle, tool usage, and task events.
 */

import type { AgentNode, ToolCallRecord, TaskItem } from '../types/messages.js';

export interface TelemetryEvent {
  type: string;
  sessionId: string;
  data: unknown;
  timestamp: number;
}

export type TelemetryCallback = (event: TelemetryEvent) => void;

/**
 * Creates hook callbacks that emit telemetry events.
 */
export function createTelemetryHooks(sessionId: string, callback: TelemetryCallback) {
  return {
    SubagentStart: [
      {
        matcher: '.*',
        hooks: [
          async (input: any) => {
            callback({
              type: 'subagent_start',
              sessionId,
              data: { agentName: input?.agent_name, agentId: input?.agent_id },
              timestamp: Date.now(),
            });
            return {};
          },
        ],
      },
    ],
    SubagentStop: [
      {
        matcher: '.*',
        hooks: [
          async (input: any) => {
            callback({
              type: 'subagent_stop',
              sessionId,
              data: { agentId: input?.agent_id, result: input?.result },
              timestamp: Date.now(),
            });
            return {};
          },
        ],
      },
    ],
    PreToolUse: [
      {
        matcher: '.*',
        hooks: [
          async (input: any) => {
            callback({
              type: 'tool_start',
              sessionId,
              data: { toolName: input?.tool_name, toolUseId: input?.tool_use_id },
              timestamp: Date.now(),
            });
            return {};
          },
        ],
      },
    ],
    PostToolUse: [
      {
        matcher: '.*',
        hooks: [
          async (input: any) => {
            callback({
              type: 'tool_end',
              sessionId,
              data: { toolName: input?.tool_name, toolUseId: input?.tool_use_id },
              timestamp: Date.now(),
            });
            return {};
          },
        ],
      },
    ],
    TaskCompleted: [
      {
        matcher: '.*',
        hooks: [
          async (input: any) => {
            callback({
              type: 'task_completed',
              sessionId,
              data: { taskId: input?.task_id },
              timestamp: Date.now(),
            });
            return {};
          },
        ],
      },
    ],
    TeammateIdle: [
      {
        matcher: '.*',
        hooks: [
          async (input: any) => {
            callback({
              type: 'teammate_idle',
              sessionId,
              data: { agentId: input?.agent_id },
              timestamp: Date.now(),
            });
            return {};
          },
        ],
      },
    ],
  };
}
