// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tool_call.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ToolCallImpl _$$ToolCallImplFromJson(Map<String, dynamic> json) =>
    _$ToolCallImpl(
      id: json['id'] as String,
      agentId: json['agentId'] as String,
      toolName: json['toolName'] as String,
      input: json['input'],
      output: json['output'],
      startedAt: (json['startedAt'] as num).toInt(),
      endedAt: (json['endedAt'] as num?)?.toInt(),
      status: json['status'] as String,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$$ToolCallImplToJson(_$ToolCallImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'agentId': instance.agentId,
      'toolName': instance.toolName,
      'input': instance.input,
      'output': instance.output,
      'startedAt': instance.startedAt,
      'endedAt': instance.endedAt,
      'status': instance.status,
      'error': instance.error,
    };
