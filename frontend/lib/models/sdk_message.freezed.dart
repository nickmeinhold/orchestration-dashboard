// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sdk_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SdkMessage {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ContentBlock> content, MessageUsage? usage)
    assistant,
    required TResult Function(String? result, MessageUsage? usage) result,
    required TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )
    system,
    required TResult Function(List<ContentBlock> content) user,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult? Function(String? result, MessageUsage? usage)? result,
    TResult? Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult? Function(List<ContentBlock> content)? user,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult Function(String? result, MessageUsage? usage)? result,
    TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult Function(List<ContentBlock> content)? user,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssistantMessage value) assistant,
    required TResult Function(ResultMessage value) result,
    required TResult Function(SystemMessage value) system,
    required TResult Function(UserMessage value) user,
    required TResult Function(UnknownMessage value) unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssistantMessage value)? assistant,
    TResult? Function(ResultMessage value)? result,
    TResult? Function(SystemMessage value)? system,
    TResult? Function(UserMessage value)? user,
    TResult? Function(UnknownMessage value)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssistantMessage value)? assistant,
    TResult Function(ResultMessage value)? result,
    TResult Function(SystemMessage value)? system,
    TResult Function(UserMessage value)? user,
    TResult Function(UnknownMessage value)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SdkMessageCopyWith<$Res> {
  factory $SdkMessageCopyWith(
    SdkMessage value,
    $Res Function(SdkMessage) then,
  ) = _$SdkMessageCopyWithImpl<$Res, SdkMessage>;
}

/// @nodoc
class _$SdkMessageCopyWithImpl<$Res, $Val extends SdkMessage>
    implements $SdkMessageCopyWith<$Res> {
  _$SdkMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AssistantMessageImplCopyWith<$Res> {
  factory _$$AssistantMessageImplCopyWith(
    _$AssistantMessageImpl value,
    $Res Function(_$AssistantMessageImpl) then,
  ) = __$$AssistantMessageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<ContentBlock> content, MessageUsage? usage});

  $MessageUsageCopyWith<$Res>? get usage;
}

/// @nodoc
class __$$AssistantMessageImplCopyWithImpl<$Res>
    extends _$SdkMessageCopyWithImpl<$Res, _$AssistantMessageImpl>
    implements _$$AssistantMessageImplCopyWith<$Res> {
  __$$AssistantMessageImplCopyWithImpl(
    _$AssistantMessageImpl _value,
    $Res Function(_$AssistantMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? content = null, Object? usage = freezed}) {
    return _then(
      _$AssistantMessageImpl(
        content:
            null == content
                ? _value._content
                : content // ignore: cast_nullable_to_non_nullable
                    as List<ContentBlock>,
        usage:
            freezed == usage
                ? _value.usage
                : usage // ignore: cast_nullable_to_non_nullable
                    as MessageUsage?,
      ),
    );
  }

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageUsageCopyWith<$Res>? get usage {
    if (_value.usage == null) {
      return null;
    }

    return $MessageUsageCopyWith<$Res>(_value.usage!, (value) {
      return _then(_value.copyWith(usage: value));
    });
  }
}

/// @nodoc

class _$AssistantMessageImpl implements AssistantMessage {
  const _$AssistantMessageImpl({
    required final List<ContentBlock> content,
    this.usage,
  }) : _content = content;

  final List<ContentBlock> _content;
  @override
  List<ContentBlock> get content {
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_content);
  }

  @override
  final MessageUsage? usage;

  @override
  String toString() {
    return 'SdkMessage.assistant(content: $content, usage: $usage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssistantMessageImpl &&
            const DeepCollectionEquality().equals(other._content, _content) &&
            (identical(other.usage, usage) || other.usage == usage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_content),
    usage,
  );

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssistantMessageImplCopyWith<_$AssistantMessageImpl> get copyWith =>
      __$$AssistantMessageImplCopyWithImpl<_$AssistantMessageImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ContentBlock> content, MessageUsage? usage)
    assistant,
    required TResult Function(String? result, MessageUsage? usage) result,
    required TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )
    system,
    required TResult Function(List<ContentBlock> content) user,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return assistant(content, usage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult? Function(String? result, MessageUsage? usage)? result,
    TResult? Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult? Function(List<ContentBlock> content)? user,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return assistant?.call(content, usage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult Function(String? result, MessageUsage? usage)? result,
    TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult Function(List<ContentBlock> content)? user,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (assistant != null) {
      return assistant(content, usage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssistantMessage value) assistant,
    required TResult Function(ResultMessage value) result,
    required TResult Function(SystemMessage value) system,
    required TResult Function(UserMessage value) user,
    required TResult Function(UnknownMessage value) unknown,
  }) {
    return assistant(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssistantMessage value)? assistant,
    TResult? Function(ResultMessage value)? result,
    TResult? Function(SystemMessage value)? system,
    TResult? Function(UserMessage value)? user,
    TResult? Function(UnknownMessage value)? unknown,
  }) {
    return assistant?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssistantMessage value)? assistant,
    TResult Function(ResultMessage value)? result,
    TResult Function(SystemMessage value)? system,
    TResult Function(UserMessage value)? user,
    TResult Function(UnknownMessage value)? unknown,
    required TResult orElse(),
  }) {
    if (assistant != null) {
      return assistant(this);
    }
    return orElse();
  }
}

abstract class AssistantMessage implements SdkMessage {
  const factory AssistantMessage({
    required final List<ContentBlock> content,
    final MessageUsage? usage,
  }) = _$AssistantMessageImpl;

  List<ContentBlock> get content;
  MessageUsage? get usage;

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssistantMessageImplCopyWith<_$AssistantMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResultMessageImplCopyWith<$Res> {
  factory _$$ResultMessageImplCopyWith(
    _$ResultMessageImpl value,
    $Res Function(_$ResultMessageImpl) then,
  ) = __$$ResultMessageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? result, MessageUsage? usage});

  $MessageUsageCopyWith<$Res>? get usage;
}

/// @nodoc
class __$$ResultMessageImplCopyWithImpl<$Res>
    extends _$SdkMessageCopyWithImpl<$Res, _$ResultMessageImpl>
    implements _$$ResultMessageImplCopyWith<$Res> {
  __$$ResultMessageImplCopyWithImpl(
    _$ResultMessageImpl _value,
    $Res Function(_$ResultMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? result = freezed, Object? usage = freezed}) {
    return _then(
      _$ResultMessageImpl(
        result:
            freezed == result
                ? _value.result
                : result // ignore: cast_nullable_to_non_nullable
                    as String?,
        usage:
            freezed == usage
                ? _value.usage
                : usage // ignore: cast_nullable_to_non_nullable
                    as MessageUsage?,
      ),
    );
  }

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageUsageCopyWith<$Res>? get usage {
    if (_value.usage == null) {
      return null;
    }

    return $MessageUsageCopyWith<$Res>(_value.usage!, (value) {
      return _then(_value.copyWith(usage: value));
    });
  }
}

/// @nodoc

class _$ResultMessageImpl implements ResultMessage {
  const _$ResultMessageImpl({this.result, this.usage});

  @override
  final String? result;
  @override
  final MessageUsage? usage;

  @override
  String toString() {
    return 'SdkMessage.result(result: $result, usage: $usage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResultMessageImpl &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.usage, usage) || other.usage == usage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, result, usage);

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResultMessageImplCopyWith<_$ResultMessageImpl> get copyWith =>
      __$$ResultMessageImplCopyWithImpl<_$ResultMessageImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ContentBlock> content, MessageUsage? usage)
    assistant,
    required TResult Function(String? result, MessageUsage? usage) result,
    required TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )
    system,
    required TResult Function(List<ContentBlock> content) user,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return result(this.result, usage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult? Function(String? result, MessageUsage? usage)? result,
    TResult? Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult? Function(List<ContentBlock> content)? user,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return result?.call(this.result, usage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult Function(String? result, MessageUsage? usage)? result,
    TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult Function(List<ContentBlock> content)? user,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this.result, usage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssistantMessage value) assistant,
    required TResult Function(ResultMessage value) result,
    required TResult Function(SystemMessage value) system,
    required TResult Function(UserMessage value) user,
    required TResult Function(UnknownMessage value) unknown,
  }) {
    return result(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssistantMessage value)? assistant,
    TResult? Function(ResultMessage value)? result,
    TResult? Function(SystemMessage value)? system,
    TResult? Function(UserMessage value)? user,
    TResult? Function(UnknownMessage value)? unknown,
  }) {
    return result?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssistantMessage value)? assistant,
    TResult Function(ResultMessage value)? result,
    TResult Function(SystemMessage value)? system,
    TResult Function(UserMessage value)? user,
    TResult Function(UnknownMessage value)? unknown,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this);
    }
    return orElse();
  }
}

abstract class ResultMessage implements SdkMessage {
  const factory ResultMessage({
    final String? result,
    final MessageUsage? usage,
  }) = _$ResultMessageImpl;

  String? get result;
  MessageUsage? get usage;

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResultMessageImplCopyWith<_$ResultMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SystemMessageImplCopyWith<$Res> {
  factory _$$SystemMessageImplCopyWith(
    _$SystemMessageImpl value,
    $Res Function(_$SystemMessageImpl) then,
  ) = __$$SystemMessageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String subtype, @JsonKey(name: 'session_id') String? sessionId});
}

/// @nodoc
class __$$SystemMessageImplCopyWithImpl<$Res>
    extends _$SdkMessageCopyWithImpl<$Res, _$SystemMessageImpl>
    implements _$$SystemMessageImplCopyWith<$Res> {
  __$$SystemMessageImplCopyWithImpl(
    _$SystemMessageImpl _value,
    $Res Function(_$SystemMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? subtype = null, Object? sessionId = freezed}) {
    return _then(
      _$SystemMessageImpl(
        subtype:
            null == subtype
                ? _value.subtype
                : subtype // ignore: cast_nullable_to_non_nullable
                    as String,
        sessionId:
            freezed == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                    as String?,
      ),
    );
  }
}

/// @nodoc

class _$SystemMessageImpl implements SystemMessage {
  const _$SystemMessageImpl({
    required this.subtype,
    @JsonKey(name: 'session_id') this.sessionId,
  });

  @override
  final String subtype;
  @override
  @JsonKey(name: 'session_id')
  final String? sessionId;

  @override
  String toString() {
    return 'SdkMessage.system(subtype: $subtype, sessionId: $sessionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SystemMessageImpl &&
            (identical(other.subtype, subtype) || other.subtype == subtype) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subtype, sessionId);

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SystemMessageImplCopyWith<_$SystemMessageImpl> get copyWith =>
      __$$SystemMessageImplCopyWithImpl<_$SystemMessageImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ContentBlock> content, MessageUsage? usage)
    assistant,
    required TResult Function(String? result, MessageUsage? usage) result,
    required TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )
    system,
    required TResult Function(List<ContentBlock> content) user,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return system(subtype, sessionId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult? Function(String? result, MessageUsage? usage)? result,
    TResult? Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult? Function(List<ContentBlock> content)? user,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return system?.call(subtype, sessionId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult Function(String? result, MessageUsage? usage)? result,
    TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult Function(List<ContentBlock> content)? user,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (system != null) {
      return system(subtype, sessionId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssistantMessage value) assistant,
    required TResult Function(ResultMessage value) result,
    required TResult Function(SystemMessage value) system,
    required TResult Function(UserMessage value) user,
    required TResult Function(UnknownMessage value) unknown,
  }) {
    return system(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssistantMessage value)? assistant,
    TResult? Function(ResultMessage value)? result,
    TResult? Function(SystemMessage value)? system,
    TResult? Function(UserMessage value)? user,
    TResult? Function(UnknownMessage value)? unknown,
  }) {
    return system?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssistantMessage value)? assistant,
    TResult Function(ResultMessage value)? result,
    TResult Function(SystemMessage value)? system,
    TResult Function(UserMessage value)? user,
    TResult Function(UnknownMessage value)? unknown,
    required TResult orElse(),
  }) {
    if (system != null) {
      return system(this);
    }
    return orElse();
  }
}

abstract class SystemMessage implements SdkMessage {
  const factory SystemMessage({
    required final String subtype,
    @JsonKey(name: 'session_id') final String? sessionId,
  }) = _$SystemMessageImpl;

  String get subtype;
  @JsonKey(name: 'session_id')
  String? get sessionId;

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SystemMessageImplCopyWith<_$SystemMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UserMessageImplCopyWith<$Res> {
  factory _$$UserMessageImplCopyWith(
    _$UserMessageImpl value,
    $Res Function(_$UserMessageImpl) then,
  ) = __$$UserMessageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<ContentBlock> content});
}

/// @nodoc
class __$$UserMessageImplCopyWithImpl<$Res>
    extends _$SdkMessageCopyWithImpl<$Res, _$UserMessageImpl>
    implements _$$UserMessageImplCopyWith<$Res> {
  __$$UserMessageImplCopyWithImpl(
    _$UserMessageImpl _value,
    $Res Function(_$UserMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? content = null}) {
    return _then(
      _$UserMessageImpl(
        content:
            null == content
                ? _value._content
                : content // ignore: cast_nullable_to_non_nullable
                    as List<ContentBlock>,
      ),
    );
  }
}

/// @nodoc

class _$UserMessageImpl implements UserMessage {
  const _$UserMessageImpl({required final List<ContentBlock> content})
    : _content = content;

  final List<ContentBlock> _content;
  @override
  List<ContentBlock> get content {
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_content);
  }

  @override
  String toString() {
    return 'SdkMessage.user(content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserMessageImpl &&
            const DeepCollectionEquality().equals(other._content, _content));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_content));

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserMessageImplCopyWith<_$UserMessageImpl> get copyWith =>
      __$$UserMessageImplCopyWithImpl<_$UserMessageImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ContentBlock> content, MessageUsage? usage)
    assistant,
    required TResult Function(String? result, MessageUsage? usage) result,
    required TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )
    system,
    required TResult Function(List<ContentBlock> content) user,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return user(content);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult? Function(String? result, MessageUsage? usage)? result,
    TResult? Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult? Function(List<ContentBlock> content)? user,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return user?.call(content);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult Function(String? result, MessageUsage? usage)? result,
    TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult Function(List<ContentBlock> content)? user,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (user != null) {
      return user(content);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssistantMessage value) assistant,
    required TResult Function(ResultMessage value) result,
    required TResult Function(SystemMessage value) system,
    required TResult Function(UserMessage value) user,
    required TResult Function(UnknownMessage value) unknown,
  }) {
    return user(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssistantMessage value)? assistant,
    TResult? Function(ResultMessage value)? result,
    TResult? Function(SystemMessage value)? system,
    TResult? Function(UserMessage value)? user,
    TResult? Function(UnknownMessage value)? unknown,
  }) {
    return user?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssistantMessage value)? assistant,
    TResult Function(ResultMessage value)? result,
    TResult Function(SystemMessage value)? system,
    TResult Function(UserMessage value)? user,
    TResult Function(UnknownMessage value)? unknown,
    required TResult orElse(),
  }) {
    if (user != null) {
      return user(this);
    }
    return orElse();
  }
}

abstract class UserMessage implements SdkMessage {
  const factory UserMessage({required final List<ContentBlock> content}) =
      _$UserMessageImpl;

  List<ContentBlock> get content;

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserMessageImplCopyWith<_$UserMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnknownMessageImplCopyWith<$Res> {
  factory _$$UnknownMessageImplCopyWith(
    _$UnknownMessageImpl value,
    $Res Function(_$UnknownMessageImpl) then,
  ) = __$$UnknownMessageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String rawType, Map<String, dynamic>? data});
}

/// @nodoc
class __$$UnknownMessageImplCopyWithImpl<$Res>
    extends _$SdkMessageCopyWithImpl<$Res, _$UnknownMessageImpl>
    implements _$$UnknownMessageImplCopyWith<$Res> {
  __$$UnknownMessageImplCopyWithImpl(
    _$UnknownMessageImpl _value,
    $Res Function(_$UnknownMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rawType = null, Object? data = freezed}) {
    return _then(
      _$UnknownMessageImpl(
        rawType:
            null == rawType
                ? _value.rawType
                : rawType // ignore: cast_nullable_to_non_nullable
                    as String,
        data:
            freezed == data
                ? _value._data
                : data // ignore: cast_nullable_to_non_nullable
                    as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc

class _$UnknownMessageImpl implements UnknownMessage {
  const _$UnknownMessageImpl({
    required this.rawType,
    final Map<String, dynamic>? data,
  }) : _data = data;

  @override
  final String rawType;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'SdkMessage.unknown(rawType: $rawType, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnknownMessageImpl &&
            (identical(other.rawType, rawType) || other.rawType == rawType) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    rawType,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnknownMessageImplCopyWith<_$UnknownMessageImpl> get copyWith =>
      __$$UnknownMessageImplCopyWithImpl<_$UnknownMessageImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ContentBlock> content, MessageUsage? usage)
    assistant,
    required TResult Function(String? result, MessageUsage? usage) result,
    required TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )
    system,
    required TResult Function(List<ContentBlock> content) user,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return unknown(rawType, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult? Function(String? result, MessageUsage? usage)? result,
    TResult? Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult? Function(List<ContentBlock> content)? user,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return unknown?.call(rawType, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ContentBlock> content, MessageUsage? usage)?
    assistant,
    TResult Function(String? result, MessageUsage? usage)? result,
    TResult Function(
      String subtype,
      @JsonKey(name: 'session_id') String? sessionId,
    )?
    system,
    TResult Function(List<ContentBlock> content)? user,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(rawType, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AssistantMessage value) assistant,
    required TResult Function(ResultMessage value) result,
    required TResult Function(SystemMessage value) system,
    required TResult Function(UserMessage value) user,
    required TResult Function(UnknownMessage value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AssistantMessage value)? assistant,
    TResult? Function(ResultMessage value)? result,
    TResult? Function(SystemMessage value)? system,
    TResult? Function(UserMessage value)? user,
    TResult? Function(UnknownMessage value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AssistantMessage value)? assistant,
    TResult Function(ResultMessage value)? result,
    TResult Function(SystemMessage value)? system,
    TResult Function(UserMessage value)? user,
    TResult Function(UnknownMessage value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class UnknownMessage implements SdkMessage {
  const factory UnknownMessage({
    required final String rawType,
    final Map<String, dynamic>? data,
  }) = _$UnknownMessageImpl;

  String get rawType;
  Map<String, dynamic>? get data;

  /// Create a copy of SdkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnknownMessageImplCopyWith<_$UnknownMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ContentBlock {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String id, String name, dynamic input) toolUse,
    required TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )
    toolResult,
    required TResult Function(String thinking) thinking,
    required TResult Function(String blockType, Map<String, dynamic>? data)
    unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String id, String name, dynamic input)? toolUse,
    TResult? Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult? Function(String thinking)? thinking,
    TResult? Function(String blockType, Map<String, dynamic>? data)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String id, String name, dynamic input)? toolUse,
    TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult Function(String thinking)? thinking,
    TResult Function(String blockType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextBlock value) text,
    required TResult Function(ToolUseBlock value) toolUse,
    required TResult Function(ToolResultBlock value) toolResult,
    required TResult Function(ThinkingBlock value) thinking,
    required TResult Function(UnknownBlock value) unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextBlock value)? text,
    TResult? Function(ToolUseBlock value)? toolUse,
    TResult? Function(ToolResultBlock value)? toolResult,
    TResult? Function(ThinkingBlock value)? thinking,
    TResult? Function(UnknownBlock value)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextBlock value)? text,
    TResult Function(ToolUseBlock value)? toolUse,
    TResult Function(ToolResultBlock value)? toolResult,
    TResult Function(ThinkingBlock value)? thinking,
    TResult Function(UnknownBlock value)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentBlockCopyWith<$Res> {
  factory $ContentBlockCopyWith(
    ContentBlock value,
    $Res Function(ContentBlock) then,
  ) = _$ContentBlockCopyWithImpl<$Res, ContentBlock>;
}

/// @nodoc
class _$ContentBlockCopyWithImpl<$Res, $Val extends ContentBlock>
    implements $ContentBlockCopyWith<$Res> {
  _$ContentBlockCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$TextBlockImplCopyWith<$Res> {
  factory _$$TextBlockImplCopyWith(
    _$TextBlockImpl value,
    $Res Function(_$TextBlockImpl) then,
  ) = __$$TextBlockImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String text});
}

/// @nodoc
class __$$TextBlockImplCopyWithImpl<$Res>
    extends _$ContentBlockCopyWithImpl<$Res, _$TextBlockImpl>
    implements _$$TextBlockImplCopyWith<$Res> {
  __$$TextBlockImplCopyWithImpl(
    _$TextBlockImpl _value,
    $Res Function(_$TextBlockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? text = null}) {
    return _then(
      _$TextBlockImpl(
        text:
            null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc

class _$TextBlockImpl implements TextBlock {
  const _$TextBlockImpl({required this.text});

  @override
  final String text;

  @override
  String toString() {
    return 'ContentBlock.text(text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextBlockImpl &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(runtimeType, text);

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextBlockImplCopyWith<_$TextBlockImpl> get copyWith =>
      __$$TextBlockImplCopyWithImpl<_$TextBlockImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String id, String name, dynamic input) toolUse,
    required TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )
    toolResult,
    required TResult Function(String thinking) thinking,
    required TResult Function(String blockType, Map<String, dynamic>? data)
    unknown,
  }) {
    return text(this.text);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String id, String name, dynamic input)? toolUse,
    TResult? Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult? Function(String thinking)? thinking,
    TResult? Function(String blockType, Map<String, dynamic>? data)? unknown,
  }) {
    return text?.call(this.text);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String id, String name, dynamic input)? toolUse,
    TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult Function(String thinking)? thinking,
    TResult Function(String blockType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(this.text);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextBlock value) text,
    required TResult Function(ToolUseBlock value) toolUse,
    required TResult Function(ToolResultBlock value) toolResult,
    required TResult Function(ThinkingBlock value) thinking,
    required TResult Function(UnknownBlock value) unknown,
  }) {
    return text(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextBlock value)? text,
    TResult? Function(ToolUseBlock value)? toolUse,
    TResult? Function(ToolResultBlock value)? toolResult,
    TResult? Function(ThinkingBlock value)? thinking,
    TResult? Function(UnknownBlock value)? unknown,
  }) {
    return text?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextBlock value)? text,
    TResult Function(ToolUseBlock value)? toolUse,
    TResult Function(ToolResultBlock value)? toolResult,
    TResult Function(ThinkingBlock value)? thinking,
    TResult Function(UnknownBlock value)? unknown,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(this);
    }
    return orElse();
  }
}

abstract class TextBlock implements ContentBlock {
  const factory TextBlock({required final String text}) = _$TextBlockImpl;

  String get text;

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextBlockImplCopyWith<_$TextBlockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToolUseBlockImplCopyWith<$Res> {
  factory _$$ToolUseBlockImplCopyWith(
    _$ToolUseBlockImpl value,
    $Res Function(_$ToolUseBlockImpl) then,
  ) = __$$ToolUseBlockImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id, String name, dynamic input});
}

/// @nodoc
class __$$ToolUseBlockImplCopyWithImpl<$Res>
    extends _$ContentBlockCopyWithImpl<$Res, _$ToolUseBlockImpl>
    implements _$$ToolUseBlockImplCopyWith<$Res> {
  __$$ToolUseBlockImplCopyWithImpl(
    _$ToolUseBlockImpl _value,
    $Res Function(_$ToolUseBlockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? input = freezed}) {
    return _then(
      _$ToolUseBlockImpl(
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
        input:
            freezed == input
                ? _value.input
                : input // ignore: cast_nullable_to_non_nullable
                    as dynamic,
      ),
    );
  }
}

/// @nodoc

class _$ToolUseBlockImpl implements ToolUseBlock {
  const _$ToolUseBlockImpl({required this.id, required this.name, this.input});

  @override
  final String id;
  @override
  final String name;
  @override
  final dynamic input;

  @override
  String toString() {
    return 'ContentBlock.toolUse(id: $id, name: $name, input: $input)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToolUseBlockImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.input, input));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    const DeepCollectionEquality().hash(input),
  );

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToolUseBlockImplCopyWith<_$ToolUseBlockImpl> get copyWith =>
      __$$ToolUseBlockImplCopyWithImpl<_$ToolUseBlockImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String id, String name, dynamic input) toolUse,
    required TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )
    toolResult,
    required TResult Function(String thinking) thinking,
    required TResult Function(String blockType, Map<String, dynamic>? data)
    unknown,
  }) {
    return toolUse(id, name, input);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String id, String name, dynamic input)? toolUse,
    TResult? Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult? Function(String thinking)? thinking,
    TResult? Function(String blockType, Map<String, dynamic>? data)? unknown,
  }) {
    return toolUse?.call(id, name, input);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String id, String name, dynamic input)? toolUse,
    TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult Function(String thinking)? thinking,
    TResult Function(String blockType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (toolUse != null) {
      return toolUse(id, name, input);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextBlock value) text,
    required TResult Function(ToolUseBlock value) toolUse,
    required TResult Function(ToolResultBlock value) toolResult,
    required TResult Function(ThinkingBlock value) thinking,
    required TResult Function(UnknownBlock value) unknown,
  }) {
    return toolUse(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextBlock value)? text,
    TResult? Function(ToolUseBlock value)? toolUse,
    TResult? Function(ToolResultBlock value)? toolResult,
    TResult? Function(ThinkingBlock value)? thinking,
    TResult? Function(UnknownBlock value)? unknown,
  }) {
    return toolUse?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextBlock value)? text,
    TResult Function(ToolUseBlock value)? toolUse,
    TResult Function(ToolResultBlock value)? toolResult,
    TResult Function(ThinkingBlock value)? thinking,
    TResult Function(UnknownBlock value)? unknown,
    required TResult orElse(),
  }) {
    if (toolUse != null) {
      return toolUse(this);
    }
    return orElse();
  }
}

abstract class ToolUseBlock implements ContentBlock {
  const factory ToolUseBlock({
    required final String id,
    required final String name,
    final dynamic input,
  }) = _$ToolUseBlockImpl;

  String get id;
  String get name;
  dynamic get input;

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToolUseBlockImplCopyWith<_$ToolUseBlockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToolResultBlockImplCopyWith<$Res> {
  factory _$$ToolResultBlockImplCopyWith(
    _$ToolResultBlockImpl value,
    $Res Function(_$ToolResultBlockImpl) then,
  ) = __$$ToolResultBlockImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    @JsonKey(name: 'tool_use_id') String toolUseId,
    dynamic content,
    @JsonKey(name: 'is_error') bool isError,
  });
}

/// @nodoc
class __$$ToolResultBlockImplCopyWithImpl<$Res>
    extends _$ContentBlockCopyWithImpl<$Res, _$ToolResultBlockImpl>
    implements _$$ToolResultBlockImplCopyWith<$Res> {
  __$$ToolResultBlockImplCopyWithImpl(
    _$ToolResultBlockImpl _value,
    $Res Function(_$ToolResultBlockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? toolUseId = null,
    Object? content = freezed,
    Object? isError = null,
  }) {
    return _then(
      _$ToolResultBlockImpl(
        toolUseId:
            null == toolUseId
                ? _value.toolUseId
                : toolUseId // ignore: cast_nullable_to_non_nullable
                    as String,
        content:
            freezed == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                    as dynamic,
        isError:
            null == isError
                ? _value.isError
                : isError // ignore: cast_nullable_to_non_nullable
                    as bool,
      ),
    );
  }
}

/// @nodoc

class _$ToolResultBlockImpl implements ToolResultBlock {
  const _$ToolResultBlockImpl({
    @JsonKey(name: 'tool_use_id') required this.toolUseId,
    this.content,
    @JsonKey(name: 'is_error') this.isError = false,
  });

  @override
  @JsonKey(name: 'tool_use_id')
  final String toolUseId;
  @override
  final dynamic content;
  @override
  @JsonKey(name: 'is_error')
  final bool isError;

  @override
  String toString() {
    return 'ContentBlock.toolResult(toolUseId: $toolUseId, content: $content, isError: $isError)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToolResultBlockImpl &&
            (identical(other.toolUseId, toolUseId) ||
                other.toolUseId == toolUseId) &&
            const DeepCollectionEquality().equals(other.content, content) &&
            (identical(other.isError, isError) || other.isError == isError));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    toolUseId,
    const DeepCollectionEquality().hash(content),
    isError,
  );

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToolResultBlockImplCopyWith<_$ToolResultBlockImpl> get copyWith =>
      __$$ToolResultBlockImplCopyWithImpl<_$ToolResultBlockImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String id, String name, dynamic input) toolUse,
    required TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )
    toolResult,
    required TResult Function(String thinking) thinking,
    required TResult Function(String blockType, Map<String, dynamic>? data)
    unknown,
  }) {
    return toolResult(toolUseId, content, isError);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String id, String name, dynamic input)? toolUse,
    TResult? Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult? Function(String thinking)? thinking,
    TResult? Function(String blockType, Map<String, dynamic>? data)? unknown,
  }) {
    return toolResult?.call(toolUseId, content, isError);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String id, String name, dynamic input)? toolUse,
    TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult Function(String thinking)? thinking,
    TResult Function(String blockType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (toolResult != null) {
      return toolResult(toolUseId, content, isError);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextBlock value) text,
    required TResult Function(ToolUseBlock value) toolUse,
    required TResult Function(ToolResultBlock value) toolResult,
    required TResult Function(ThinkingBlock value) thinking,
    required TResult Function(UnknownBlock value) unknown,
  }) {
    return toolResult(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextBlock value)? text,
    TResult? Function(ToolUseBlock value)? toolUse,
    TResult? Function(ToolResultBlock value)? toolResult,
    TResult? Function(ThinkingBlock value)? thinking,
    TResult? Function(UnknownBlock value)? unknown,
  }) {
    return toolResult?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextBlock value)? text,
    TResult Function(ToolUseBlock value)? toolUse,
    TResult Function(ToolResultBlock value)? toolResult,
    TResult Function(ThinkingBlock value)? thinking,
    TResult Function(UnknownBlock value)? unknown,
    required TResult orElse(),
  }) {
    if (toolResult != null) {
      return toolResult(this);
    }
    return orElse();
  }
}

abstract class ToolResultBlock implements ContentBlock {
  const factory ToolResultBlock({
    @JsonKey(name: 'tool_use_id') required final String toolUseId,
    final dynamic content,
    @JsonKey(name: 'is_error') final bool isError,
  }) = _$ToolResultBlockImpl;

  @JsonKey(name: 'tool_use_id')
  String get toolUseId;
  dynamic get content;
  @JsonKey(name: 'is_error')
  bool get isError;

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToolResultBlockImplCopyWith<_$ToolResultBlockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ThinkingBlockImplCopyWith<$Res> {
  factory _$$ThinkingBlockImplCopyWith(
    _$ThinkingBlockImpl value,
    $Res Function(_$ThinkingBlockImpl) then,
  ) = __$$ThinkingBlockImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String thinking});
}

/// @nodoc
class __$$ThinkingBlockImplCopyWithImpl<$Res>
    extends _$ContentBlockCopyWithImpl<$Res, _$ThinkingBlockImpl>
    implements _$$ThinkingBlockImplCopyWith<$Res> {
  __$$ThinkingBlockImplCopyWithImpl(
    _$ThinkingBlockImpl _value,
    $Res Function(_$ThinkingBlockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? thinking = null}) {
    return _then(
      _$ThinkingBlockImpl(
        thinking:
            null == thinking
                ? _value.thinking
                : thinking // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc

class _$ThinkingBlockImpl implements ThinkingBlock {
  const _$ThinkingBlockImpl({required this.thinking});

  @override
  final String thinking;

  @override
  String toString() {
    return 'ContentBlock.thinking(thinking: $thinking)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ThinkingBlockImpl &&
            (identical(other.thinking, thinking) ||
                other.thinking == thinking));
  }

  @override
  int get hashCode => Object.hash(runtimeType, thinking);

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ThinkingBlockImplCopyWith<_$ThinkingBlockImpl> get copyWith =>
      __$$ThinkingBlockImplCopyWithImpl<_$ThinkingBlockImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String id, String name, dynamic input) toolUse,
    required TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )
    toolResult,
    required TResult Function(String thinking) thinking,
    required TResult Function(String blockType, Map<String, dynamic>? data)
    unknown,
  }) {
    return thinking(this.thinking);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String id, String name, dynamic input)? toolUse,
    TResult? Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult? Function(String thinking)? thinking,
    TResult? Function(String blockType, Map<String, dynamic>? data)? unknown,
  }) {
    return thinking?.call(this.thinking);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String id, String name, dynamic input)? toolUse,
    TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult Function(String thinking)? thinking,
    TResult Function(String blockType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (thinking != null) {
      return thinking(this.thinking);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextBlock value) text,
    required TResult Function(ToolUseBlock value) toolUse,
    required TResult Function(ToolResultBlock value) toolResult,
    required TResult Function(ThinkingBlock value) thinking,
    required TResult Function(UnknownBlock value) unknown,
  }) {
    return thinking(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextBlock value)? text,
    TResult? Function(ToolUseBlock value)? toolUse,
    TResult? Function(ToolResultBlock value)? toolResult,
    TResult? Function(ThinkingBlock value)? thinking,
    TResult? Function(UnknownBlock value)? unknown,
  }) {
    return thinking?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextBlock value)? text,
    TResult Function(ToolUseBlock value)? toolUse,
    TResult Function(ToolResultBlock value)? toolResult,
    TResult Function(ThinkingBlock value)? thinking,
    TResult Function(UnknownBlock value)? unknown,
    required TResult orElse(),
  }) {
    if (thinking != null) {
      return thinking(this);
    }
    return orElse();
  }
}

abstract class ThinkingBlock implements ContentBlock {
  const factory ThinkingBlock({required final String thinking}) =
      _$ThinkingBlockImpl;

  String get thinking;

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ThinkingBlockImplCopyWith<_$ThinkingBlockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnknownBlockImplCopyWith<$Res> {
  factory _$$UnknownBlockImplCopyWith(
    _$UnknownBlockImpl value,
    $Res Function(_$UnknownBlockImpl) then,
  ) = __$$UnknownBlockImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String blockType, Map<String, dynamic>? data});
}

/// @nodoc
class __$$UnknownBlockImplCopyWithImpl<$Res>
    extends _$ContentBlockCopyWithImpl<$Res, _$UnknownBlockImpl>
    implements _$$UnknownBlockImplCopyWith<$Res> {
  __$$UnknownBlockImplCopyWithImpl(
    _$UnknownBlockImpl _value,
    $Res Function(_$UnknownBlockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? blockType = null, Object? data = freezed}) {
    return _then(
      _$UnknownBlockImpl(
        blockType:
            null == blockType
                ? _value.blockType
                : blockType // ignore: cast_nullable_to_non_nullable
                    as String,
        data:
            freezed == data
                ? _value._data
                : data // ignore: cast_nullable_to_non_nullable
                    as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc

class _$UnknownBlockImpl implements UnknownBlock {
  const _$UnknownBlockImpl({
    required this.blockType,
    final Map<String, dynamic>? data,
  }) : _data = data;

  @override
  final String blockType;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'ContentBlock.unknown(blockType: $blockType, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnknownBlockImpl &&
            (identical(other.blockType, blockType) ||
                other.blockType == blockType) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    blockType,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnknownBlockImplCopyWith<_$UnknownBlockImpl> get copyWith =>
      __$$UnknownBlockImplCopyWithImpl<_$UnknownBlockImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String id, String name, dynamic input) toolUse,
    required TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )
    toolResult,
    required TResult Function(String thinking) thinking,
    required TResult Function(String blockType, Map<String, dynamic>? data)
    unknown,
  }) {
    return unknown(blockType, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String id, String name, dynamic input)? toolUse,
    TResult? Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult? Function(String thinking)? thinking,
    TResult? Function(String blockType, Map<String, dynamic>? data)? unknown,
  }) {
    return unknown?.call(blockType, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String id, String name, dynamic input)? toolUse,
    TResult Function(
      @JsonKey(name: 'tool_use_id') String toolUseId,
      dynamic content,
      @JsonKey(name: 'is_error') bool isError,
    )?
    toolResult,
    TResult Function(String thinking)? thinking,
    TResult Function(String blockType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(blockType, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextBlock value) text,
    required TResult Function(ToolUseBlock value) toolUse,
    required TResult Function(ToolResultBlock value) toolResult,
    required TResult Function(ThinkingBlock value) thinking,
    required TResult Function(UnknownBlock value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextBlock value)? text,
    TResult? Function(ToolUseBlock value)? toolUse,
    TResult? Function(ToolResultBlock value)? toolResult,
    TResult? Function(ThinkingBlock value)? thinking,
    TResult? Function(UnknownBlock value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextBlock value)? text,
    TResult Function(ToolUseBlock value)? toolUse,
    TResult Function(ToolResultBlock value)? toolResult,
    TResult Function(ThinkingBlock value)? thinking,
    TResult Function(UnknownBlock value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class UnknownBlock implements ContentBlock {
  const factory UnknownBlock({
    required final String blockType,
    final Map<String, dynamic>? data,
  }) = _$UnknownBlockImpl;

  String get blockType;
  Map<String, dynamic>? get data;

  /// Create a copy of ContentBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnknownBlockImplCopyWith<_$UnknownBlockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MessageUsage _$MessageUsageFromJson(Map<String, dynamic> json) {
  return _MessageUsage.fromJson(json);
}

/// @nodoc
mixin _$MessageUsage {
  @JsonKey(name: 'input_tokens')
  int get inputTokens => throw _privateConstructorUsedError;
  @JsonKey(name: 'output_tokens')
  int get outputTokens => throw _privateConstructorUsedError;
  @JsonKey(name: 'cache_read_input_tokens')
  int get cacheReadTokens => throw _privateConstructorUsedError;
  @JsonKey(name: 'cache_creation_input_tokens')
  int get cacheWriteTokens => throw _privateConstructorUsedError;

  /// Serializes this MessageUsage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MessageUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MessageUsageCopyWith<MessageUsage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageUsageCopyWith<$Res> {
  factory $MessageUsageCopyWith(
    MessageUsage value,
    $Res Function(MessageUsage) then,
  ) = _$MessageUsageCopyWithImpl<$Res, MessageUsage>;
  @useResult
  $Res call({
    @JsonKey(name: 'input_tokens') int inputTokens,
    @JsonKey(name: 'output_tokens') int outputTokens,
    @JsonKey(name: 'cache_read_input_tokens') int cacheReadTokens,
    @JsonKey(name: 'cache_creation_input_tokens') int cacheWriteTokens,
  });
}

/// @nodoc
class _$MessageUsageCopyWithImpl<$Res, $Val extends MessageUsage>
    implements $MessageUsageCopyWith<$Res> {
  _$MessageUsageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MessageUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inputTokens = null,
    Object? outputTokens = null,
    Object? cacheReadTokens = null,
    Object? cacheWriteTokens = null,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MessageUsageImplCopyWith<$Res>
    implements $MessageUsageCopyWith<$Res> {
  factory _$$MessageUsageImplCopyWith(
    _$MessageUsageImpl value,
    $Res Function(_$MessageUsageImpl) then,
  ) = __$$MessageUsageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'input_tokens') int inputTokens,
    @JsonKey(name: 'output_tokens') int outputTokens,
    @JsonKey(name: 'cache_read_input_tokens') int cacheReadTokens,
    @JsonKey(name: 'cache_creation_input_tokens') int cacheWriteTokens,
  });
}

/// @nodoc
class __$$MessageUsageImplCopyWithImpl<$Res>
    extends _$MessageUsageCopyWithImpl<$Res, _$MessageUsageImpl>
    implements _$$MessageUsageImplCopyWith<$Res> {
  __$$MessageUsageImplCopyWithImpl(
    _$MessageUsageImpl _value,
    $Res Function(_$MessageUsageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MessageUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inputTokens = null,
    Object? outputTokens = null,
    Object? cacheReadTokens = null,
    Object? cacheWriteTokens = null,
  }) {
    return _then(
      _$MessageUsageImpl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageUsageImpl implements _MessageUsage {
  const _$MessageUsageImpl({
    @JsonKey(name: 'input_tokens') this.inputTokens = 0,
    @JsonKey(name: 'output_tokens') this.outputTokens = 0,
    @JsonKey(name: 'cache_read_input_tokens') this.cacheReadTokens = 0,
    @JsonKey(name: 'cache_creation_input_tokens') this.cacheWriteTokens = 0,
  });

  factory _$MessageUsageImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageUsageImplFromJson(json);

  @override
  @JsonKey(name: 'input_tokens')
  final int inputTokens;
  @override
  @JsonKey(name: 'output_tokens')
  final int outputTokens;
  @override
  @JsonKey(name: 'cache_read_input_tokens')
  final int cacheReadTokens;
  @override
  @JsonKey(name: 'cache_creation_input_tokens')
  final int cacheWriteTokens;

  @override
  String toString() {
    return 'MessageUsage(inputTokens: $inputTokens, outputTokens: $outputTokens, cacheReadTokens: $cacheReadTokens, cacheWriteTokens: $cacheWriteTokens)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageUsageImpl &&
            (identical(other.inputTokens, inputTokens) ||
                other.inputTokens == inputTokens) &&
            (identical(other.outputTokens, outputTokens) ||
                other.outputTokens == outputTokens) &&
            (identical(other.cacheReadTokens, cacheReadTokens) ||
                other.cacheReadTokens == cacheReadTokens) &&
            (identical(other.cacheWriteTokens, cacheWriteTokens) ||
                other.cacheWriteTokens == cacheWriteTokens));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    inputTokens,
    outputTokens,
    cacheReadTokens,
    cacheWriteTokens,
  );

  /// Create a copy of MessageUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageUsageImplCopyWith<_$MessageUsageImpl> get copyWith =>
      __$$MessageUsageImplCopyWithImpl<_$MessageUsageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageUsageImplToJson(this);
  }
}

abstract class _MessageUsage implements MessageUsage {
  const factory _MessageUsage({
    @JsonKey(name: 'input_tokens') final int inputTokens,
    @JsonKey(name: 'output_tokens') final int outputTokens,
    @JsonKey(name: 'cache_read_input_tokens') final int cacheReadTokens,
    @JsonKey(name: 'cache_creation_input_tokens') final int cacheWriteTokens,
  }) = _$MessageUsageImpl;

  factory _MessageUsage.fromJson(Map<String, dynamic> json) =
      _$MessageUsageImpl.fromJson;

  @override
  @JsonKey(name: 'input_tokens')
  int get inputTokens;
  @override
  @JsonKey(name: 'output_tokens')
  int get outputTokens;
  @override
  @JsonKey(name: 'cache_read_input_tokens')
  int get cacheReadTokens;
  @override
  @JsonKey(name: 'cache_creation_input_tokens')
  int get cacheWriteTokens;

  /// Create a copy of MessageUsage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MessageUsageImplCopyWith<_$MessageUsageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
