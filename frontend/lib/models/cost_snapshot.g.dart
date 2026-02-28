// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CostSnapshotImpl _$$CostSnapshotImplFromJson(Map<String, dynamic> json) =>
    _$CostSnapshotImpl(
      totalCost: (json['totalCost'] as num?)?.toDouble() ?? 0.0,
      inputTokens: (json['inputTokens'] as num?)?.toInt() ?? 0,
      outputTokens: (json['outputTokens'] as num?)?.toInt() ?? 0,
      cacheReadTokens: (json['cacheReadTokens'] as num?)?.toInt() ?? 0,
      cacheWriteTokens: (json['cacheWriteTokens'] as num?)?.toInt() ?? 0,
      perModel:
          (json['perModel'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry(k, ModelCost.fromJson(e as Map<String, dynamic>)),
          ) ??
          const {},
      history:
          (json['history'] as List<dynamic>?)
              ?.map((e) => CostPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CostSnapshotImplToJson(_$CostSnapshotImpl instance) =>
    <String, dynamic>{
      'totalCost': instance.totalCost,
      'inputTokens': instance.inputTokens,
      'outputTokens': instance.outputTokens,
      'cacheReadTokens': instance.cacheReadTokens,
      'cacheWriteTokens': instance.cacheWriteTokens,
      'perModel': instance.perModel,
      'history': instance.history,
    };

_$ModelCostImpl _$$ModelCostImplFromJson(Map<String, dynamic> json) =>
    _$ModelCostImpl(
      inputTokens: (json['inputTokens'] as num?)?.toInt() ?? 0,
      outputTokens: (json['outputTokens'] as num?)?.toInt() ?? 0,
      cost: (json['cost'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$ModelCostImplToJson(_$ModelCostImpl instance) =>
    <String, dynamic>{
      'inputTokens': instance.inputTokens,
      'outputTokens': instance.outputTokens,
      'cost': instance.cost,
    };

_$CostPointImpl _$$CostPointImplFromJson(Map<String, dynamic> json) =>
    _$CostPointImpl(
      timestamp: (json['timestamp'] as num).toInt(),
      cost: (json['cost'] as num).toDouble(),
    );

Map<String, dynamic> _$$CostPointImplToJson(_$CostPointImpl instance) =>
    <String, dynamic>{'timestamp': instance.timestamp, 'cost': instance.cost};
