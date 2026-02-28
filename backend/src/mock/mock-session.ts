import { EventEmitter } from 'events';
import { v4 as uuidv4 } from 'uuid';

/**
 * Generates realistic SDK message sequences for frontend development
 * without requiring actual Claude API calls.
 */
export class MockSessionGenerator extends EventEmitter {
  private sessionId: string;
  private running = false;

  constructor() {
    super();
    this.sessionId = uuidv4();
  }

  /** Run a simulated session emitting SDK-like messages. */
  async run(): Promise<void> {
    this.running = true;

    // System init
    this.emitMessage({
      type: 'system',
      subtype: 'init',
      session_id: this.sessionId,
    });

    await this.delay(500);

    // Simulated assistant thinking and responding
    const tools = ['Read', 'Glob', 'Grep', 'Edit', 'Write', 'Bash'];
    const files = ['src/main.ts', 'src/utils.ts', 'src/config.ts', 'package.json'];

    for (let turn = 0; turn < 5 && this.running; turn++) {
      // Assistant message with tool use
      const toolName = tools[turn % tools.length];
      const toolId = uuidv4();
      const fileName = files[turn % files.length];

      this.emitMessage({
        type: 'assistant',
        content: [
          { type: 'text', text: `Let me ${toolName.toLowerCase()} the file ${fileName}...` },
          { type: 'tool_use', id: toolId, name: toolName, input: { file_path: fileName } },
        ],
        usage: {
          input_tokens: 1500 + Math.floor(Math.random() * 500),
          output_tokens: 200 + Math.floor(Math.random() * 300),
        },
      });

      await this.delay(800 + Math.random() * 1200);

      // Tool result
      this.emitMessage({
        type: 'user',
        content: [
          {
            type: 'tool_result',
            tool_use_id: toolId,
            content: `Contents of ${fileName}: // ... mock content ...`,
          },
        ],
      });

      await this.delay(400 + Math.random() * 600);
    }

    // Final result message
    this.emitMessage({
      type: 'result',
      result: 'Analysis complete. Found 3 files that need refactoring.',
      usage: {
        input_tokens: 500,
        output_tokens: 150,
      },
    });

    this.running = false;
  }

  stop(): void {
    this.running = false;
  }

  private emitMessage(message: any): void {
    this.emit('message', {
      sessionId: this.sessionId,
      message,
      timestamp: Date.now(),
    });
  }

  private delay(ms: number): Promise<void> {
    return new Promise((resolve) => setTimeout(resolve, ms));
  }
}
