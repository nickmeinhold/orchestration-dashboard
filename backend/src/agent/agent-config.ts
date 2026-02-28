import type { AgentDefinitionConfig } from '../ws/protocol.js';

/** Registry of reusable agent definitions. */
export class AgentConfigRegistry {
  private configs = new Map<string, AgentDefinitionConfig>();

  register(name: string, config: AgentDefinitionConfig): void {
    this.configs.set(name, config);
  }

  get(name: string): AgentDefinitionConfig | undefined {
    return this.configs.get(name);
  }

  getAll(): Record<string, AgentDefinitionConfig> {
    return Object.fromEntries(this.configs);
  }

  delete(name: string): boolean {
    return this.configs.delete(name);
  }

  list(): Array<{ name: string; config: AgentDefinitionConfig }> {
    return Array.from(this.configs.entries()).map(([name, config]) => ({ name, config }));
  }
}
