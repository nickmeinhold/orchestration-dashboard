// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent_node.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AgentNodeImpl _$$AgentNodeImplFromJson(Map<String, dynamic> json) =>
    _$AgentNodeImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      parentId: json['parentId'] as String?,
      status: json['status'] as String,
      model: json['model'] as String?,
      activeTool: json['activeTool'] as String?,
      startedAt: (json['startedAt'] as num).toInt(),
      endedAt: (json['endedAt'] as num?)?.toInt(),
      children:
          (json['children'] as List<dynamic>?)
              ?.map((e) => AgentNode.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$AgentNodeImplToJson(_$AgentNodeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'parentId': instance.parentId,
      'status': instance.status,
      'model': instance.model,
      'activeTool': instance.activeTool,
      'startedAt': instance.startedAt,
      'endedAt': instance.endedAt,
      'children': instance.children,
    };
