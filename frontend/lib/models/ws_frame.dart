import 'package:freezed_annotation/freezed_annotation.dart';

part 'ws_frame.freezed.dart';

/// Server -> Client WebSocket frames.
@freezed
sealed class WsFrame with _$WsFrame {
  const factory WsFrame.sdkMessage({
    required String sessionId,
    required Map<String, dynamic> message,
    required int timestamp,
  }) = SdkMessageFrame;

  const factory WsFrame.sessionCreated({
    required String sessionId,
    required Map<String, dynamic> config,
    required int timestamp,
  }) = SessionCreatedFrame;

  const factory WsFrame.sessionEnded({
    required String sessionId,
    required Map<String, dynamic> result,
    required int timestamp,
  }) = SessionEndedFrame;

  const factory WsFrame.sessionList({
    required List<Map<String, dynamic>> sessions,
    required int timestamp,
  }) = SessionListFrame;

  const factory WsFrame.agentTreeUpdate({
    required String sessionId,
    required Map<String, dynamic> tree,
    required int timestamp,
  }) = AgentTreeUpdateFrame;

  const factory WsFrame.costUpdate({
    required String sessionId,
    required Map<String, dynamic> cost,
    required int timestamp,
  }) = CostUpdateFrame;

  const factory WsFrame.toolCallUpdate({
    required String sessionId,
    required Map<String, dynamic> toolCall,
    required int timestamp,
  }) = ToolCallUpdateFrame;

  const factory WsFrame.taskUpdate({
    required String sessionId,
    required List<Map<String, dynamic>> tasks,
    required int timestamp,
  }) = TaskUpdateFrame;

  const factory WsFrame.rateLimitUpdate({
    required String sessionId,
    required Map<String, dynamic> rateLimit,
    required int timestamp,
  }) = RateLimitUpdateFrame;

  const factory WsFrame.error({
    required String code,
    required String message,
    required int timestamp,
  }) = ErrorFrame;

  const factory WsFrame.heartbeat({
    required int timestamp,
  }) = HeartbeatFrame;

  const factory WsFrame.unknown({
    required String rawType,
    Map<String, dynamic>? data,
  }) = UnknownFrame;

  factory WsFrame.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String?;
    switch (type) {
      case 'sdk_message':
        return WsFrame.sdkMessage(
          sessionId: json['sessionId'] as String,
          message: json['message'] as Map<String, dynamic>,
          timestamp: json['timestamp'] as int,
        );
      case 'session_created':
        return WsFrame.sessionCreated(
          sessionId: json['sessionId'] as String,
          config: json['config'] as Map<String, dynamic>,
          timestamp: json['timestamp'] as int,
        );
      case 'session_ended':
        return WsFrame.sessionEnded(
          sessionId: json['sessionId'] as String,
          result: json['result'] as Map<String, dynamic>,
          timestamp: json['timestamp'] as int,
        );
      case 'session_list':
        return WsFrame.sessionList(
          sessions: (json['sessions'] as List<dynamic>)
              .cast<Map<String, dynamic>>(),
          timestamp: json['timestamp'] as int,
        );
      case 'agent_tree_update':
        return WsFrame.agentTreeUpdate(
          sessionId: json['sessionId'] as String,
          tree: json['tree'] as Map<String, dynamic>,
          timestamp: json['timestamp'] as int,
        );
      case 'cost_update':
        return WsFrame.costUpdate(
          sessionId: json['sessionId'] as String,
          cost: json['cost'] as Map<String, dynamic>,
          timestamp: json['timestamp'] as int,
        );
      case 'tool_call_update':
        return WsFrame.toolCallUpdate(
          sessionId: json['sessionId'] as String,
          toolCall: json['toolCall'] as Map<String, dynamic>,
          timestamp: json['timestamp'] as int,
        );
      case 'task_update':
        return WsFrame.taskUpdate(
          sessionId: json['sessionId'] as String,
          tasks: (json['tasks'] as List<dynamic>)
              .cast<Map<String, dynamic>>(),
          timestamp: json['timestamp'] as int,
        );
      case 'rate_limit_update':
        return WsFrame.rateLimitUpdate(
          sessionId: json['sessionId'] as String,
          rateLimit: json['rateLimit'] as Map<String, dynamic>,
          timestamp: json['timestamp'] as int,
        );
      case 'error':
        return WsFrame.error(
          code: json['code'] as String,
          message: json['message'] as String,
          timestamp: json['timestamp'] as int,
        );
      case 'heartbeat':
        return WsFrame.heartbeat(
          timestamp: json['timestamp'] as int,
        );
      default:
        return WsFrame.unknown(
          rawType: type ?? 'null',
          data: json,
        );
    }
  }
}
