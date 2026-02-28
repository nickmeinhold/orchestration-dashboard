import 'package:freezed_annotation/freezed_annotation.dart';

part 'cost_snapshot.freezed.dart';
part 'cost_snapshot.g.dart';

@freezed
class CostSnapshot with _$CostSnapshot {
  const factory CostSnapshot({
    @Default(0.0) double totalCost,
    @Default(0) int inputTokens,
    @Default(0) int outputTokens,
    @Default(0) int cacheReadTokens,
    @Default(0) int cacheWriteTokens,
    @Default({}) Map<String, ModelCost> perModel,
    @Default([]) List<CostPoint> history,
  }) = _CostSnapshot;

  factory CostSnapshot.fromJson(Map<String, dynamic> json) =>
      _$CostSnapshotFromJson(json);
}

@freezed
class ModelCost with _$ModelCost {
  const factory ModelCost({
    @Default(0) int inputTokens,
    @Default(0) int outputTokens,
    @Default(0.0) double cost,
  }) = _ModelCost;

  factory ModelCost.fromJson(Map<String, dynamic> json) =>
      _$ModelCostFromJson(json);
}

@freezed
class CostPoint with _$CostPoint {
  const factory CostPoint({
    required int timestamp,
    required double cost,
  }) = _CostPoint;

  factory CostPoint.fromJson(Map<String, dynamic> json) =>
      _$CostPointFromJson(json);
}
