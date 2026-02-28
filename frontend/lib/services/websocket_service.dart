import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../config.dart';
import '../models/ws_frame.dart';
import '../utils/message_parser.dart';

/// Raw WebSocket I/O service.
/// Handles connection, reconnection, sending, and receiving frames.
class WebSocketService {
  WebSocketChannel? _channel;
  final _frameController = StreamController<WsFrame>.broadcast();
  final _connectionController = StreamController<bool>.broadcast();
  Timer? _reconnectTimer;
  Timer? _heartbeatTimer;
  bool _intentionalClose = false;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 10;
  static const Duration _reconnectBaseDelay = Duration(seconds: 1);

  /// Stream of parsed WebSocket frames from the server.
  Stream<WsFrame> get frames => _frameController.stream;

  /// Stream of connection state changes (true = connected).
  Stream<bool> get connectionState => _connectionController.stream;

  /// Whether currently connected.
  bool get isConnected => _channel != null;

  /// Connect to the WebSocket server.
  void connect() {
    _intentionalClose = false;
    _doConnect();
  }

  void _doConnect() {
    try {
      _channel = WebSocketChannel.connect(Uri.parse(AppConfig.wsUrl));
      _connectionController.add(true);
      _reconnectAttempts = 0;

      _channel!.stream.listen(
        (data) {
          final frame = MessageParser.parseWsFrame(data.toString());
          if (frame != null) {
            _frameController.add(frame);
          }
        },
        onError: (error) {
          _connectionController.add(false);
          _scheduleReconnect();
        },
        onDone: () {
          _connectionController.add(false);
          if (!_intentionalClose) {
            _scheduleReconnect();
          }
        },
      );
    } catch (e) {
      _connectionController.add(false);
      _scheduleReconnect();
    }
  }

  /// Send a client frame to the server.
  void send(Map<String, dynamic> frame) {
    if (_channel != null) {
      _channel!.sink.add(jsonEncode(frame));
    }
  }

  /// Send a launch_session frame.
  void launchSession({
    required String prompt,
    String? model,
    List<String>? allowedTools,
    String? permissionMode,
    String? systemPrompt,
    int? maxTurns,
    double? maxBudgetUsd,
    String? cwd,
  }) {
    send({
      'type': 'launch_session',
      'config': {
        'prompt': prompt,
        if (model != null) 'model': model,
        if (allowedTools != null) 'allowedTools': allowedTools,
        if (permissionMode != null) 'permissionMode': permissionMode,
        if (systemPrompt != null) 'systemPrompt': systemPrompt,
        if (maxTurns != null) 'maxTurns': maxTurns,
        if (maxBudgetUsd != null) 'maxBudgetUsd': maxBudgetUsd,
        if (cwd != null) 'cwd': cwd,
      },
    });
  }

  /// Subscribe to a session's events.
  void subscribeSession(String sessionId) {
    send({'type': 'subscribe_session', 'sessionId': sessionId});
  }

  /// Unsubscribe from a session's events.
  void unsubscribeSession(String sessionId) {
    send({'type': 'unsubscribe_session', 'sessionId': sessionId});
  }

  /// Interrupt a running session.
  void interruptSession(String sessionId) {
    send({'type': 'interrupt_session', 'sessionId': sessionId});
  }

  /// Close a session.
  void closeSession(String sessionId) {
    send({'type': 'close_session', 'sessionId': sessionId});
  }

  /// Request the session list.
  void listSessions() {
    send({'type': 'list_sessions'});
  }

  void _scheduleReconnect() {
    if (_intentionalClose || _reconnectAttempts >= _maxReconnectAttempts) return;
    _reconnectAttempts++;
    final delay = _reconnectBaseDelay * (1 << (_reconnectAttempts - 1).clamp(0, 5));
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(delay, _doConnect);
  }

  /// Disconnect from the WebSocket server.
  void disconnect() {
    _intentionalClose = true;
    _reconnectTimer?.cancel();
    _heartbeatTimer?.cancel();
    _channel?.sink.close();
    _channel = null;
    _connectionController.add(false);
  }

  /// Clean up resources.
  void dispose() {
    disconnect();
    _frameController.close();
    _connectionController.close();
  }
}
