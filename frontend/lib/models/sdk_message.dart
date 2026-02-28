import 'package:freezed_annotation/freezed_annotation.dart';

part 'sdk_message.freezed.dart';
part 'sdk_message.g.dart';

/// Mirrors the Agent SDK message types.
/// Each variant corresponds to a message the SDK can emit.
@freezed
sealed class SdkMessage with _$SdkMessage {
  const factory SdkMessage.assistant({
    required List<ContentBlock> content,
    MessageUsage? usage,
  }) = AssistantMessage;

  const factory SdkMessage.result({
    String? result,
    MessageUsage? usage,
  }) = ResultMessage;

  const factory SdkMessage.system({
    required String subtype,
    @JsonKey(name: 'session_id') String? sessionId,
  }) = SystemMessage;

  const factory SdkMessage.user({
    required List<ContentBlock> content,
  }) = UserMessage;

  const factory SdkMessage.unknown({
    required String rawType,
    Map<String, dynamic>? data,
  }) = UnknownMessage;

  factory SdkMessage.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String?;
    switch (type) {
      case 'assistant':
        return SdkMessage.assistant(
          content: (json['content'] as List<dynamic>?)
                  ?.map((e) => ContentBlock.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              [],
          usage: json['usage'] != null
              ? MessageUsage.fromJson(json['usage'] as Map<String, dynamic>)
              : null,
        );
      case 'result':
        return SdkMessage.result(
          result: json['result'] as String?,
          usage: json['usage'] != null
              ? MessageUsage.fromJson(json['usage'] as Map<String, dynamic>)
              : null,
        );
      case 'system':
        return SdkMessage.system(
          subtype: json['subtype'] as String? ?? 'unknown',
          sessionId: json['session_id'] as String?,
        );
      case 'user':
        return SdkMessage.user(
          content: (json['content'] as List<dynamic>?)
                  ?.map((e) => ContentBlock.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              [],
        );
      default:
        return SdkMessage.unknown(
          rawType: type ?? 'null',
          data: json,
        );
    }
  }
}

@freezed
class ContentBlock with _$ContentBlock {
  const factory ContentBlock.text({
    required String text,
  }) = TextBlock;

  const factory ContentBlock.toolUse({
    required String id,
    required String name,
    dynamic input,
  }) = ToolUseBlock;

  const factory ContentBlock.toolResult({
    @JsonKey(name: 'tool_use_id') required String toolUseId,
    dynamic content,
    @JsonKey(name: 'is_error') @Default(false) bool isError,
  }) = ToolResultBlock;

  const factory ContentBlock.thinking({
    required String thinking,
  }) = ThinkingBlock;

  const factory ContentBlock.unknown({
    required String blockType,
    Map<String, dynamic>? data,
  }) = UnknownBlock;

  factory ContentBlock.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String?;
    switch (type) {
      case 'text':
        return ContentBlock.text(text: json['text'] as String? ?? '');
      case 'tool_use':
        return ContentBlock.toolUse(
          id: json['id'] as String? ?? '',
          name: json['name'] as String? ?? '',
          input: json['input'],
        );
      case 'tool_result':
        return ContentBlock.toolResult(
          toolUseId: json['tool_use_id'] as String? ?? '',
          content: json['content'],
          isError: json['is_error'] as bool? ?? false,
        );
      case 'thinking':
        return ContentBlock.thinking(
          thinking: json['thinking'] as String? ?? '',
        );
      default:
        return ContentBlock.unknown(
          blockType: type ?? 'null',
          data: json,
        );
    }
  }
}

@freezed
class MessageUsage with _$MessageUsage {
  const factory MessageUsage({
    @JsonKey(name: 'input_tokens') @Default(0) int inputTokens,
    @JsonKey(name: 'output_tokens') @Default(0) int outputTokens,
    @JsonKey(name: 'cache_read_input_tokens') @Default(0) int cacheReadTokens,
    @JsonKey(name: 'cache_creation_input_tokens') @Default(0) int cacheWriteTokens,
  }) = _MessageUsage;

  factory MessageUsage.fromJson(Map<String, dynamic> json) =>
      _$MessageUsageFromJson(json);
}
