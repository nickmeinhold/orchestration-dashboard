import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/websocket_service.dart';
import '../models/ws_frame.dart';

/// Global WebSocket service instance.
final websocketServiceProvider = Provider<WebSocketService>((ref) {
  final service = WebSocketService();
  service.connect();
  ref.onDispose(() => service.dispose());
  return service;
});

/// Stream of all incoming WebSocket frames.
final wsFrameStreamProvider = StreamProvider<WsFrame>((ref) {
  final service = ref.watch(websocketServiceProvider);
  return service.frames;
});

/// WebSocket connection state.
final wsConnectionProvider = StreamProvider<bool>((ref) {
  final service = ref.watch(websocketServiceProvider);
  return service.connectionState;
});
