// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sdk_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageUsageImpl _$$MessageUsageImplFromJson(Map<String, dynamic> json) =>
    _$MessageUsageImpl(
      inputTokens: (json['input_tokens'] as num?)?.toInt() ?? 0,
      outputTokens: (json['output_tokens'] as num?)?.toInt() ?? 0,
      cacheReadTokens: (json['cache_read_input_tokens'] as num?)?.toInt() ?? 0,
      cacheWriteTokens:
          (json['cache_creation_input_tokens'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$MessageUsageImplToJson(_$MessageUsageImpl instance) =>
    <String, dynamic>{
      'input_tokens': instance.inputTokens,
      'output_tokens': instance.outputTokens,
      'cache_read_input_tokens': instance.cacheReadTokens,
      'cache_creation_input_tokens': instance.cacheWriteTokens,
    };
