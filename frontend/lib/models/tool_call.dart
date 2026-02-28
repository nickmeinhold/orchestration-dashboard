import 'package:freezed_annotation/freezed_annotation.dart';

part 'tool_call.freezed.dart';
part 'tool_call.g.dart';

@freezed
class ToolCall with _$ToolCall {
  const factory ToolCall({
    required String id,
    required String agentId,
    required String toolName,
    dynamic input,
    dynamic output,
    required int startedAt,
    int? endedAt,
    required String status,
    String? error,
  }) = _ToolCall;

  factory ToolCall.fromJson(Map<String, dynamic> json) =>
      _$ToolCallFromJson(json);
}
