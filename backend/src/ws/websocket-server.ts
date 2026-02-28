import { WebSocketServer, WebSocket } from 'ws';
import type { Server } from 'http';
import { createServerFrame, parseClientFrame, type ServerFrame, type ClientFrame } from './protocol.js';
import type { AgentManager } from '../agent/agent-manager.js';

interface ConnectedClient {
  ws: WebSocket;
  subscribedSessions: Set<string>;
}

/**
 * Manages WebSocket connections, subscriptions, and message routing.
 */
export class DashboardWebSocketServer {
  private wss: WebSocketServer;
  private clients = new Set<ConnectedClient>();
  private manager: AgentManager;
  private heartbeatInterval: ReturnType<typeof setInterval>;

  constructor(server: Server, manager: AgentManager) {
    this.manager = manager;
    this.wss = new WebSocketServer({ server, path: '/ws' });

    this.wss.on('connection', (ws) => this.handleConnection(ws));

    // Heartbeat every 30 seconds
    this.heartbeatInterval = setInterval(() => {
      this.broadcast({ type: 'heartbeat', timestamp: Date.now() });
    }, 30_000);
  }

  private handleConnection(ws: WebSocket): void {
    const client: ConnectedClient = { ws, subscribedSessions: new Set() };
    this.clients.add(client);

    console.log(`[WS] Client connected (${this.clients.size} total)`);

    ws.on('message', (data) => {
      const frame = parseClientFrame(data.toString());
      if (frame) {
        this.handleClientFrame(client, frame);
      }
    });

    ws.on('close', () => {
      this.clients.delete(client);
      console.log(`[WS] Client disconnected (${this.clients.size} total)`);
    });

    ws.on('error', (err) => {
      console.error('[WS] Client error:', err.message);
    });
  }

  private handleClientFrame(client: ConnectedClient, frame: ClientFrame): void {
    switch (frame.type) {
      case 'launch_session':
        this.handleLaunchSession(client, frame.config);
        break;
      case 'subscribe_session':
        client.subscribedSessions.add(frame.sessionId);
        break;
      case 'unsubscribe_session':
        client.subscribedSessions.delete(frame.sessionId);
        break;
      case 'interrupt_session':
        this.manager.interruptSession(frame.sessionId);
        break;
      case 'close_session':
        this.manager.closeSession(frame.sessionId);
        break;
      case 'list_sessions':
        this.sendToClient(client, {
          type: 'session_list',
          sessions: this.manager.listSessions(),
          timestamp: Date.now(),
        });
        break;
    }
  }

  private async handleLaunchSession(client: ConnectedClient, config: any): Promise<void> {
    try {
      const sessionId = await this.manager.launchSession(config);
      client.subscribedSessions.add(sessionId);

      const session = this.manager.getSession(sessionId);
      this.sendToClient(client, {
        type: 'session_created',
        sessionId,
        config: session!.config,
        timestamp: Date.now(),
      });
    } catch (err) {
      this.sendToClient(client, {
        type: 'error',
        code: 'LAUNCH_FAILED',
        message: err instanceof Error ? err.message : String(err),
        timestamp: Date.now(),
      });
    }
  }

  /** Send an event to all clients subscribed to a session. */
  sendToSubscribers(sessionId: string, frame: ServerFrame): void {
    for (const client of this.clients) {
      if (client.subscribedSessions.has(sessionId) && client.ws.readyState === WebSocket.OPEN) {
        client.ws.send(createServerFrame(frame));
      }
    }
  }

  /** Broadcast to all connected clients. */
  broadcast(frame: ServerFrame): void {
    const data = createServerFrame(frame);
    for (const client of this.clients) {
      if (client.ws.readyState === WebSocket.OPEN) {
        client.ws.send(data);
      }
    }
  }

  private sendToClient(client: ConnectedClient, frame: ServerFrame): void {
    if (client.ws.readyState === WebSocket.OPEN) {
      client.ws.send(createServerFrame(frame));
    }
  }

  close(): void {
    clearInterval(this.heartbeatInterval);
    this.wss.close();
  }
}
