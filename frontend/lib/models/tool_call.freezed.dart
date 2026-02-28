// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tool_call.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ToolCall _$ToolCallFromJson(Map<String, dynamic> json) {
  return _ToolCall.fromJson(json);
}

/// @nodoc
mixin _$ToolCall {
  String get id => throw _privateConstructorUsedError;
  String get agentId => throw _privateConstructorUsedError;
  String get toolName => throw _privateConstructorUsedError;
  dynamic get input => throw _privateConstructorUsedError;
  dynamic get output => throw _privateConstructorUsedError;
  int get startedAt => throw _privateConstructorUsedError;
  int? get endedAt => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Serializes this ToolCall to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ToolCall
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ToolCallCopyWith<ToolCall> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ToolCallCopyWith<$Res> {
  factory $ToolCallCopyWith(ToolCall value, $Res Function(ToolCall) then) =
      _$ToolCallCopyWithImpl<$Res, ToolCall>;
  @useResult
  $Res call({
    String id,
    String agentId,
    String toolName,
    dynamic input,
    dynamic output,
    int startedAt,
    int? endedAt,
    String status,
    String? error,
  });
}

/// @nodoc
class _$ToolCallCopyWithImpl<$Res, $Val extends ToolCall>
    implements $ToolCallCopyWith<$Res> {
  _$ToolCallCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ToolCall
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? agentId = null,
    Object? toolName = null,
    Object? input = freezed,
    Object? output = freezed,
    Object? startedAt = null,
    Object? endedAt = freezed,
    Object? status = null,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String,
            agentId:
                null == agentId
                    ? _value.agentId
                    : agentId // ignore: cast_nullable_to_non_nullable
                        as String,
            toolName:
                null == toolName
                    ? _value.toolName
                    : toolName // ignore: cast_nullable_to_non_nullable
                        as String,
            input:
                freezed == input
                    ? _value.input
                    : input // ignore: cast_nullable_to_non_nullable
                        as dynamic,
            output:
                freezed == output
                    ? _value.output
                    : output // ignore: cast_nullable_to_non_nullable
                        as dynamic,
            startedAt:
                null == startedAt
                    ? _value.startedAt
                    : startedAt // ignore: cast_nullable_to_non_nullable
                        as int,
            endedAt:
                freezed == endedAt
                    ? _value.endedAt
                    : endedAt // ignore: cast_nullable_to_non_nullable
                        as int?,
            status:
                null == status
                    ? _value.status
                    : status // ignore: cast_nullable_to_non_nullable
                        as String,
            error:
                freezed == error
                    ? _value.error
                    : error // ignore: cast_nullable_to_non_nullable
                        as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ToolCallImplCopyWith<$Res>
    implements $ToolCallCopyWith<$Res> {
  factory _$$ToolCallImplCopyWith(
    _$ToolCallImpl value,
    $Res Function(_$ToolCallImpl) then,
  ) = __$$ToolCallImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String agentId,
    String toolName,
    dynamic input,
    dynamic output,
    int startedAt,
    int? endedAt,
    String status,
    String? error,
  });
}

/// @nodoc
class __$$ToolCallImplCopyWithImpl<$Res>
    extends _$ToolCallCopyWithImpl<$Res, _$ToolCallImpl>
    implements _$$ToolCallImplCopyWith<$Res> {
  __$$ToolCallImplCopyWithImpl(
    _$ToolCallImpl _value,
    $Res Function(_$ToolCallImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ToolCall
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? agentId = null,
    Object? toolName = null,
    Object? input = freezed,
    Object? output = freezed,
    Object? startedAt = null,
    Object? endedAt = freezed,
    Object? status = null,
    Object? error = freezed,
  }) {
    return _then(
      _$ToolCallImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        agentId:
            null == agentId
                ? _value.agentId
                : agentId // ignore: cast_nullable_to_non_nullable
                    as String,
        toolName:
            null == toolName
                ? _value.toolName
                : toolName // ignore: cast_nullable_to_non_nullable
                    as String,
        input:
            freezed == input
                ? _value.input
                : input // ignore: cast_nullable_to_non_nullable
                    as dynamic,
        output:
            freezed == output
                ? _value.output
                : output // ignore: cast_nullable_to_non_nullable
                    as dynamic,
        startedAt:
            null == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                    as int,
        endedAt:
            freezed == endedAt
                ? _value.endedAt
                : endedAt // ignore: cast_nullable_to_non_nullable
                    as int?,
        status:
            null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                    as String,
        error:
            freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                    as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ToolCallImpl implements _ToolCall {
  const _$ToolCallImpl({
    required this.id,
    required this.agentId,
    required this.toolName,
    this.input,
    this.output,
    required this.startedAt,
    this.endedAt,
    required this.status,
    this.error,
  });

  factory _$ToolCallImpl.fromJson(Map<String, dynamic> json) =>
      _$$ToolCallImplFromJson(json);

  @override
  final String id;
  @override
  final String agentId;
  @override
  final String toolName;
  @override
  final dynamic input;
  @override
  final dynamic output;
  @override
  final int startedAt;
  @override
  final int? endedAt;
  @override
  final String status;
  @override
  final String? error;

  @override
  String toString() {
    return 'ToolCall(id: $id, agentId: $agentId, toolName: $toolName, input: $input, output: $output, startedAt: $startedAt, endedAt: $endedAt, status: $status, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToolCallImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.agentId, agentId) || other.agentId == agentId) &&
            (identical(other.toolName, toolName) ||
                other.toolName == toolName) &&
            const DeepCollectionEquality().equals(other.input, input) &&
            const DeepCollectionEquality().equals(other.output, output) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.endedAt, endedAt) || other.endedAt == endedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    agentId,
    toolName,
    const DeepCollectionEquality().hash(input),
    const DeepCollectionEquality().hash(output),
    startedAt,
    endedAt,
    status,
    error,
  );

  /// Create a copy of ToolCall
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToolCallImplCopyWith<_$ToolCallImpl> get copyWith =>
      __$$ToolCallImplCopyWithImpl<_$ToolCallImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ToolCallImplToJson(this);
  }
}

abstract class _ToolCall implements ToolCall {
  const factory _ToolCall({
    required final String id,
    required final String agentId,
    required final String toolName,
    final dynamic input,
    final dynamic output,
    required final int startedAt,
    final int? endedAt,
    required final String status,
    final String? error,
  }) = _$ToolCallImpl;

  factory _ToolCall.fromJson(Map<String, dynamic> json) =
      _$ToolCallImpl.fromJson;

  @override
  String get id;
  @override
  String get agentId;
  @override
  String get toolName;
  @override
  dynamic get input;
  @override
  dynamic get output;
  @override
  int get startedAt;
  @override
  int? get endedAt;
  @override
  String get status;
  @override
  String? get error;

  /// Create a copy of ToolCall
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToolCallImplCopyWith<_$ToolCallImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
