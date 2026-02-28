// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_node.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AgentNode _$AgentNodeFromJson(Map<String, dynamic> json) {
  return _AgentNode.fromJson(json);
}

/// @nodoc
mixin _$AgentNode {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get parentId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get model => throw _privateConstructorUsedError;
  String? get activeTool => throw _privateConstructorUsedError;
  int get startedAt => throw _privateConstructorUsedError;
  int? get endedAt => throw _privateConstructorUsedError;
  List<AgentNode> get children => throw _privateConstructorUsedError;

  /// Serializes this AgentNode to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AgentNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AgentNodeCopyWith<AgentNode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AgentNodeCopyWith<$Res> {
  factory $AgentNodeCopyWith(AgentNode value, $Res Function(AgentNode) then) =
      _$AgentNodeCopyWithImpl<$Res, AgentNode>;
  @useResult
  $Res call({
    String id,
    String name,
    String? parentId,
    String status,
    String? model,
    String? activeTool,
    int startedAt,
    int? endedAt,
    List<AgentNode> children,
  });
}

/// @nodoc
class _$AgentNodeCopyWithImpl<$Res, $Val extends AgentNode>
    implements $AgentNodeCopyWith<$Res> {
  _$AgentNodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AgentNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? parentId = freezed,
    Object? status = null,
    Object? model = freezed,
    Object? activeTool = freezed,
    Object? startedAt = null,
    Object? endedAt = freezed,
    Object? children = null,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            parentId:
                freezed == parentId
                    ? _value.parentId
                    : parentId // ignore: cast_nullable_to_non_nullable
                        as String?,
            status:
                null == status
                    ? _value.status
                    : status // ignore: cast_nullable_to_non_nullable
                        as String,
            model:
                freezed == model
                    ? _value.model
                    : model // ignore: cast_nullable_to_non_nullable
                        as String?,
            activeTool:
                freezed == activeTool
                    ? _value.activeTool
                    : activeTool // ignore: cast_nullable_to_non_nullable
                        as String?,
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
            children:
                null == children
                    ? _value.children
                    : children // ignore: cast_nullable_to_non_nullable
                        as List<AgentNode>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AgentNodeImplCopyWith<$Res>
    implements $AgentNodeCopyWith<$Res> {
  factory _$$AgentNodeImplCopyWith(
    _$AgentNodeImpl value,
    $Res Function(_$AgentNodeImpl) then,
  ) = __$$AgentNodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? parentId,
    String status,
    String? model,
    String? activeTool,
    int startedAt,
    int? endedAt,
    List<AgentNode> children,
  });
}

/// @nodoc
class __$$AgentNodeImplCopyWithImpl<$Res>
    extends _$AgentNodeCopyWithImpl<$Res, _$AgentNodeImpl>
    implements _$$AgentNodeImplCopyWith<$Res> {
  __$$AgentNodeImplCopyWithImpl(
    _$AgentNodeImpl _value,
    $Res Function(_$AgentNodeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AgentNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? parentId = freezed,
    Object? status = null,
    Object? model = freezed,
    Object? activeTool = freezed,
    Object? startedAt = null,
    Object? endedAt = freezed,
    Object? children = null,
  }) {
    return _then(
      _$AgentNodeImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        parentId:
            freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                    as String?,
        status:
            null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                    as String,
        model:
            freezed == model
                ? _value.model
                : model // ignore: cast_nullable_to_non_nullable
                    as String?,
        activeTool:
            freezed == activeTool
                ? _value.activeTool
                : activeTool // ignore: cast_nullable_to_non_nullable
                    as String?,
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
        children:
            null == children
                ? _value._children
                : children // ignore: cast_nullable_to_non_nullable
                    as List<AgentNode>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AgentNodeImpl implements _AgentNode {
  const _$AgentNodeImpl({
    required this.id,
    required this.name,
    this.parentId,
    required this.status,
    this.model,
    this.activeTool,
    required this.startedAt,
    this.endedAt,
    final List<AgentNode> children = const [],
  }) : _children = children;

  factory _$AgentNodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$AgentNodeImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? parentId;
  @override
  final String status;
  @override
  final String? model;
  @override
  final String? activeTool;
  @override
  final int startedAt;
  @override
  final int? endedAt;
  final List<AgentNode> _children;
  @override
  @JsonKey()
  List<AgentNode> get children {
    if (_children is EqualUnmodifiableListView) return _children;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_children);
  }

  @override
  String toString() {
    return 'AgentNode(id: $id, name: $name, parentId: $parentId, status: $status, model: $model, activeTool: $activeTool, startedAt: $startedAt, endedAt: $endedAt, children: $children)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AgentNodeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.activeTool, activeTool) ||
                other.activeTool == activeTool) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.endedAt, endedAt) || other.endedAt == endedAt) &&
            const DeepCollectionEquality().equals(other._children, _children));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    parentId,
    status,
    model,
    activeTool,
    startedAt,
    endedAt,
    const DeepCollectionEquality().hash(_children),
  );

  /// Create a copy of AgentNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AgentNodeImplCopyWith<_$AgentNodeImpl> get copyWith =>
      __$$AgentNodeImplCopyWithImpl<_$AgentNodeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AgentNodeImplToJson(this);
  }
}

abstract class _AgentNode implements AgentNode {
  const factory _AgentNode({
    required final String id,
    required final String name,
    final String? parentId,
    required final String status,
    final String? model,
    final String? activeTool,
    required final int startedAt,
    final int? endedAt,
    final List<AgentNode> children,
  }) = _$AgentNodeImpl;

  factory _AgentNode.fromJson(Map<String, dynamic> json) =
      _$AgentNodeImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get parentId;
  @override
  String get status;
  @override
  String? get model;
  @override
  String? get activeTool;
  @override
  int get startedAt;
  @override
  int? get endedAt;
  @override
  List<AgentNode> get children;

  /// Create a copy of AgentNode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AgentNodeImplCopyWith<_$AgentNodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
