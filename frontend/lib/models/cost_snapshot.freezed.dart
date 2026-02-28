// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cost_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CostSnapshot _$CostSnapshotFromJson(Map<String, dynamic> json) {
  return _CostSnapshot.fromJson(json);
}

/// @nodoc
mixin _$CostSnapshot {
  double get totalCost => throw _privateConstructorUsedError;
  int get inputTokens => throw _privateConstructorUsedError;
  int get outputTokens => throw _privateConstructorUsedError;
  int get cacheReadTokens => throw _privateConstructorUsedError;
  int get cacheWriteTokens => throw _privateConstructorUsedError;
  Map<String, ModelCost> get perModel => throw _privateConstructorUsedError;
  List<CostPoint> get history => throw _privateConstructorUsedError;

  /// Serializes this CostSnapshot to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CostSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CostSnapshotCopyWith<CostSnapshot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CostSnapshotCopyWith<$Res> {
  factory $CostSnapshotCopyWith(
    CostSnapshot value,
    $Res Function(CostSnapshot) then,
  ) = _$CostSnapshotCopyWithImpl<$Res, CostSnapshot>;
  @useResult
  $Res call({
    double totalCost,
    int inputTokens,
    int outputTokens,
    int cacheReadTokens,
    int cacheWriteTokens,
    Map<String, ModelCost> perModel,
    List<CostPoint> history,
  });
}

/// @nodoc
class _$CostSnapshotCopyWithImpl<$Res, $Val extends CostSnapshot>
    implements $CostSnapshotCopyWith<$Res> {
  _$CostSnapshotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CostSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCost = null,
    Object? inputTokens = null,
    Object? outputTokens = null,
    Object? cacheReadTokens = null,
    Object? cacheWriteTokens = null,
    Object? perModel = null,
    Object? history = null,
  }) {
    return _then(
      _value.copyWith(
            totalCost:
                null == totalCost
                    ? _value.totalCost
                    : totalCost // ignore: cast_nullable_to_non_nullable
                        as double,
            inputTokens:
                null == inputTokens
                    ? _value.inputTokens
                    : inputTokens // ignore: cast_nullable_to_non_nullable
                        as int,
            outputTokens:
                null == outputTokens
                    ? _value.outputTokens
                    : outputTokens // ignore: cast_nullable_to_non_nullable
                        as int,
            cacheReadTokens:
                null == cacheReadTokens
                    ? _value.cacheReadTokens
                    : cacheReadTokens // ignore: cast_nullable_to_non_nullable
                        as int,
            cacheWriteTokens:
                null == cacheWriteTokens
                    ? _value.cacheWriteTokens
                    : cacheWriteTokens // ignore: cast_nullable_to_non_nullable
                        as int,
            perModel:
                null == perModel
                    ? _value.perModel
                    : perModel // ignore: cast_nullable_to_non_nullable
                        as Map<String, ModelCost>,
            history:
                null == history
                    ? _value.history
                    : history // ignore: cast_nullable_to_non_nullable
                        as List<CostPoint>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CostSnapshotImplCopyWith<$Res>
    implements $CostSnapshotCopyWith<$Res> {
  factory _$$CostSnapshotImplCopyWith(
    _$CostSnapshotImpl value,
    $Res Function(_$CostSnapshotImpl) then,
  ) = __$$CostSnapshotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double totalCost,
    int inputTokens,
    int outputTokens,
    int cacheReadTokens,
    int cacheWriteTokens,
    Map<String, ModelCost> perModel,
    List<CostPoint> history,
  });
}

/// @nodoc
class __$$CostSnapshotImplCopyWithImpl<$Res>
    extends _$CostSnapshotCopyWithImpl<$Res, _$CostSnapshotImpl>
    implements _$$CostSnapshotImplCopyWith<$Res> {
  __$$CostSnapshotImplCopyWithImpl(
    _$CostSnapshotImpl _value,
    $Res Function(_$CostSnapshotImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CostSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCost = null,
    Object? inputTokens = null,
    Object? outputTokens = null,
    Object? cacheReadTokens = null,
    Object? cacheWriteTokens = null,
    Object? perModel = null,
    Object? history = null,
  }) {
    return _then(
      _$CostSnapshotImpl(
        totalCost:
            null == totalCost
                ? _value.totalCost
                : totalCost // ignore: cast_nullable_to_non_nullable
                    as double,
        inputTokens:
            null == inputTokens
                ? _value.inputTokens
                : inputTokens // ignore: cast_nullable_to_non_nullable
                    as int,
        outputTokens:
            null == outputTokens
                ? _value.outputTokens
                : outputTokens // ignore: cast_nullable_to_non_nullable
                    as int,
        cacheReadTokens:
            null == cacheReadTokens
                ? _value.cacheReadTokens
                : cacheReadTokens // ignore: cast_nullable_to_non_nullable
                    as int,
        cacheWriteTokens:
            null == cacheWriteTokens
                ? _value.cacheWriteTokens
                : cacheWriteTokens // ignore: cast_nullable_to_non_nullable
                    as int,
        perModel:
            null == perModel
                ? _value._perModel
                : perModel // ignore: cast_nullable_to_non_nullable
                    as Map<String, ModelCost>,
        history:
            null == history
                ? _value._history
                : history // ignore: cast_nullable_to_non_nullable
                    as List<CostPoint>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CostSnapshotImpl implements _CostSnapshot {
  const _$CostSnapshotImpl({
    this.totalCost = 0.0,
    this.inputTokens = 0,
    this.outputTokens = 0,
    this.cacheReadTokens = 0,
    this.cacheWriteTokens = 0,
    final Map<String, ModelCost> perModel = const {},
    final List<CostPoint> history = const [],
  }) : _perModel = perModel,
       _history = history;

  factory _$CostSnapshotImpl.fromJson(Map<String, dynamic> json) =>
      _$$CostSnapshotImplFromJson(json);

  @override
  @JsonKey()
  final double totalCost;
  @override
  @JsonKey()
  final int inputTokens;
  @override
  @JsonKey()
  final int outputTokens;
  @override
  @JsonKey()
  final int cacheReadTokens;
  @override
  @JsonKey()
  final int cacheWriteTokens;
  final Map<String, ModelCost> _perModel;
  @override
  @JsonKey()
  Map<String, ModelCost> get perModel {
    if (_perModel is EqualUnmodifiableMapView) return _perModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_perModel);
  }

  final List<CostPoint> _history;
  @override
  @JsonKey()
  List<CostPoint> get history {
    if (_history is EqualUnmodifiableListView) return _history;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_history);
  }

  @override
  String toString() {
    return 'CostSnapshot(totalCost: $totalCost, inputTokens: $inputTokens, outputTokens: $outputTokens, cacheReadTokens: $cacheReadTokens, cacheWriteTokens: $cacheWriteTokens, perModel: $perModel, history: $history)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CostSnapshotImpl &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.inputTokens, inputTokens) ||
                other.inputTokens == inputTokens) &&
            (identical(other.outputTokens, outputTokens) ||
                other.outputTokens == outputTokens) &&
            (identical(other.cacheReadTokens, cacheReadTokens) ||
                other.cacheReadTokens == cacheReadTokens) &&
            (identical(other.cacheWriteTokens, cacheWriteTokens) ||
                other.cacheWriteTokens == cacheWriteTokens) &&
            const DeepCollectionEquality().equals(other._perModel, _perModel) &&
            const DeepCollectionEquality().equals(other._history, _history));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalCost,
    inputTokens,
    outputTokens,
    cacheReadTokens,
    cacheWriteTokens,
    const DeepCollectionEquality().hash(_perModel),
    const DeepCollectionEquality().hash(_history),
  );

  /// Create a copy of CostSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CostSnapshotImplCopyWith<_$CostSnapshotImpl> get copyWith =>
      __$$CostSnapshotImplCopyWithImpl<_$CostSnapshotImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CostSnapshotImplToJson(this);
  }
}

abstract class _CostSnapshot implements CostSnapshot {
  const factory _CostSnapshot({
    final double totalCost,
    final int inputTokens,
    final int outputTokens,
    final int cacheReadTokens,
    final int cacheWriteTokens,
    final Map<String, ModelCost> perModel,
    final List<CostPoint> history,
  }) = _$CostSnapshotImpl;

  factory _CostSnapshot.fromJson(Map<String, dynamic> json) =
      _$CostSnapshotImpl.fromJson;

  @override
  double get totalCost;
  @override
  int get inputTokens;
  @override
  int get outputTokens;
  @override
  int get cacheReadTokens;
  @override
  int get cacheWriteTokens;
  @override
  Map<String, ModelCost> get perModel;
  @override
  List<CostPoint> get history;

  /// Create a copy of CostSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CostSnapshotImplCopyWith<_$CostSnapshotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ModelCost _$ModelCostFromJson(Map<String, dynamic> json) {
  return _ModelCost.fromJson(json);
}

/// @nodoc
mixin _$ModelCost {
  int get inputTokens => throw _privateConstructorUsedError;
  int get outputTokens => throw _privateConstructorUsedError;
  double get cost => throw _privateConstructorUsedError;

  /// Serializes this ModelCost to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ModelCost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModelCostCopyWith<ModelCost> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModelCostCopyWith<$Res> {
  factory $ModelCostCopyWith(ModelCost value, $Res Function(ModelCost) then) =
      _$ModelCostCopyWithImpl<$Res, ModelCost>;
  @useResult
  $Res call({int inputTokens, int outputTokens, double cost});
}

/// @nodoc
class _$ModelCostCopyWithImpl<$Res, $Val extends ModelCost>
    implements $ModelCostCopyWith<$Res> {
  _$ModelCostCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModelCost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inputTokens = null,
    Object? outputTokens = null,
    Object? cost = null,
  }) {
    return _then(
      _value.copyWith(
            inputTokens:
                null == inputTokens
                    ? _value.inputTokens
                    : inputTokens // ignore: cast_nullable_to_non_nullable
                        as int,
            outputTokens:
                null == outputTokens
                    ? _value.outputTokens
                    : outputTokens // ignore: cast_nullable_to_non_nullable
                        as int,
            cost:
                null == cost
                    ? _value.cost
                    : cost // ignore: cast_nullable_to_non_nullable
                        as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ModelCostImplCopyWith<$Res>
    implements $ModelCostCopyWith<$Res> {
  factory _$$ModelCostImplCopyWith(
    _$ModelCostImpl value,
    $Res Function(_$ModelCostImpl) then,
  ) = __$$ModelCostImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int inputTokens, int outputTokens, double cost});
}

/// @nodoc
class __$$ModelCostImplCopyWithImpl<$Res>
    extends _$ModelCostCopyWithImpl<$Res, _$ModelCostImpl>
    implements _$$ModelCostImplCopyWith<$Res> {
  __$$ModelCostImplCopyWithImpl(
    _$ModelCostImpl _value,
    $Res Function(_$ModelCostImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ModelCost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inputTokens = null,
    Object? outputTokens = null,
    Object? cost = null,
  }) {
    return _then(
      _$ModelCostImpl(
        inputTokens:
            null == inputTokens
                ? _value.inputTokens
                : inputTokens // ignore: cast_nullable_to_non_nullable
                    as int,
        outputTokens:
            null == outputTokens
                ? _value.outputTokens
                : outputTokens // ignore: cast_nullable_to_non_nullable
                    as int,
        cost:
            null == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                    as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ModelCostImpl implements _ModelCost {
  const _$ModelCostImpl({
    this.inputTokens = 0,
    this.outputTokens = 0,
    this.cost = 0.0,
  });

  factory _$ModelCostImpl.fromJson(Map<String, dynamic> json) =>
      _$$ModelCostImplFromJson(json);

  @override
  @JsonKey()
  final int inputTokens;
  @override
  @JsonKey()
  final int outputTokens;
  @override
  @JsonKey()
  final double cost;

  @override
  String toString() {
    return 'ModelCost(inputTokens: $inputTokens, outputTokens: $outputTokens, cost: $cost)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModelCostImpl &&
            (identical(other.inputTokens, inputTokens) ||
                other.inputTokens == inputTokens) &&
            (identical(other.outputTokens, outputTokens) ||
                other.outputTokens == outputTokens) &&
            (identical(other.cost, cost) || other.cost == cost));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, inputTokens, outputTokens, cost);

  /// Create a copy of ModelCost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModelCostImplCopyWith<_$ModelCostImpl> get copyWith =>
      __$$ModelCostImplCopyWithImpl<_$ModelCostImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ModelCostImplToJson(this);
  }
}

abstract class _ModelCost implements ModelCost {
  const factory _ModelCost({
    final int inputTokens,
    final int outputTokens,
    final double cost,
  }) = _$ModelCostImpl;

  factory _ModelCost.fromJson(Map<String, dynamic> json) =
      _$ModelCostImpl.fromJson;

  @override
  int get inputTokens;
  @override
  int get outputTokens;
  @override
  double get cost;

  /// Create a copy of ModelCost
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModelCostImplCopyWith<_$ModelCostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CostPoint _$CostPointFromJson(Map<String, dynamic> json) {
  return _CostPoint.fromJson(json);
}

/// @nodoc
mixin _$CostPoint {
  int get timestamp => throw _privateConstructorUsedError;
  double get cost => throw _privateConstructorUsedError;

  /// Serializes this CostPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CostPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CostPointCopyWith<CostPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CostPointCopyWith<$Res> {
  factory $CostPointCopyWith(CostPoint value, $Res Function(CostPoint) then) =
      _$CostPointCopyWithImpl<$Res, CostPoint>;
  @useResult
  $Res call({int timestamp, double cost});
}

/// @nodoc
class _$CostPointCopyWithImpl<$Res, $Val extends CostPoint>
    implements $CostPointCopyWith<$Res> {
  _$CostPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CostPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? timestamp = null, Object? cost = null}) {
    return _then(
      _value.copyWith(
            timestamp:
                null == timestamp
                    ? _value.timestamp
                    : timestamp // ignore: cast_nullable_to_non_nullable
                        as int,
            cost:
                null == cost
                    ? _value.cost
                    : cost // ignore: cast_nullable_to_non_nullable
                        as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CostPointImplCopyWith<$Res>
    implements $CostPointCopyWith<$Res> {
  factory _$$CostPointImplCopyWith(
    _$CostPointImpl value,
    $Res Function(_$CostPointImpl) then,
  ) = __$$CostPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int timestamp, double cost});
}

/// @nodoc
class __$$CostPointImplCopyWithImpl<$Res>
    extends _$CostPointCopyWithImpl<$Res, _$CostPointImpl>
    implements _$$CostPointImplCopyWith<$Res> {
  __$$CostPointImplCopyWithImpl(
    _$CostPointImpl _value,
    $Res Function(_$CostPointImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CostPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? timestamp = null, Object? cost = null}) {
    return _then(
      _$CostPointImpl(
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
        cost:
            null == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                    as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CostPointImpl implements _CostPoint {
  const _$CostPointImpl({required this.timestamp, required this.cost});

  factory _$CostPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$CostPointImplFromJson(json);

  @override
  final int timestamp;
  @override
  final double cost;

  @override
  String toString() {
    return 'CostPoint(timestamp: $timestamp, cost: $cost)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CostPointImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.cost, cost) || other.cost == cost));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timestamp, cost);

  /// Create a copy of CostPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CostPointImplCopyWith<_$CostPointImpl> get copyWith =>
      __$$CostPointImplCopyWithImpl<_$CostPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CostPointImplToJson(this);
  }
}

abstract class _CostPoint implements CostPoint {
  const factory _CostPoint({
    required final int timestamp,
    required final double cost,
  }) = _$CostPointImpl;

  factory _CostPoint.fromJson(Map<String, dynamic> json) =
      _$CostPointImpl.fromJson;

  @override
  int get timestamp;
  @override
  double get cost;

  /// Create a copy of CostPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CostPointImplCopyWith<_$CostPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
