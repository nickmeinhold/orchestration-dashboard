import { AgentManager } from './agent-manager.js';
import type { AgentDefinitionConfig, LaunchConfig } from '../ws/protocol.js';
import type { TaskItem } from '../types/messages.js';
import { v4 as uuidv4 } from 'uuid';

export interface TeamConfig {
  name: string;
  coordinatorPrompt: string;
  agents: Record<string, AgentDefinitionConfig>;
  tasks: Array<{ title: string; description: string }>;
}

/**
 * Coordinates agent teams and task lists.
 * Launches a coordinator agent with subagent definitions.
 */
export class TeamOrchestrator {
  private manager: AgentManager;

  constructor(manager: AgentManager) {
    this.manager = manager;
  }

  /** Launch a team with a coordinator agent. */
  async launchTeam(config: TeamConfig): Promise<string> {
    const taskList = config.tasks
      .map((t, i) => `${i + 1}. ${t.title}: ${t.description}`)
      .join('\n');

    const prompt = `${config.coordinatorPrompt}\n\nTasks to coordinate:\n${taskList}`;

    const launchConfig: LaunchConfig = {
      prompt,
      allowedTools: ['Read', 'Glob', 'Grep', 'Edit', 'Write', 'Bash', 'Task'],
      permissionMode: 'dontAsk',
      agents: config.agents,
    };

    return this.manager.launchSession(launchConfig);
  }
}
