// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ws_frame.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$WsFrame {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WsFrameCopyWith<$Res> {
  factory $WsFrameCopyWith(WsFrame value, $Res Function(WsFrame) then) =
      _$WsFrameCopyWithImpl<$Res, WsFrame>;
}

/// @nodoc
class _$WsFrameCopyWithImpl<$Res, $Val extends WsFrame>
    implements $WsFrameCopyWith<$Res> {
  _$WsFrameCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SdkMessageFrameImplCopyWith<$Res> {
  factory _$$SdkMessageFrameImplCopyWith(
    _$SdkMessageFrameImpl value,
    $Res Function(_$SdkMessageFrameImpl) then,
  ) = __$$SdkMessageFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String sessionId, Map<String, dynamic> message, int timestamp});
}

/// @nodoc
class __$$SdkMessageFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$SdkMessageFrameImpl>
    implements _$$SdkMessageFrameImplCopyWith<$Res> {
  __$$SdkMessageFrameImplCopyWithImpl(
    _$SdkMessageFrameImpl _value,
    $Res Function(_$SdkMessageFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? message = null,
    Object? timestamp = null,
  }) {
    return _then(
      _$SdkMessageFrameImpl(
        sessionId:
            null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                    as String,
        message:
            null == message
                ? _value._message
                : message // ignore: cast_nullable_to_non_nullable
                    as Map<String, dynamic>,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$SdkMessageFrameImpl implements SdkMessageFrame {
  const _$SdkMessageFrameImpl({
    required this.sessionId,
    required final Map<String, dynamic> message,
    required this.timestamp,
  }) : _message = message;

  @override
  final String sessionId;
  final Map<String, dynamic> _message;
  @override
  Map<String, dynamic> get message {
    if (_message is EqualUnmodifiableMapView) return _message;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_message);
  }

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.sdkMessage(sessionId: $sessionId, message: $message, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SdkMessageFrameImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            const DeepCollectionEquality().equals(other._message, _message) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    const DeepCollectionEquality().hash(_message),
    timestamp,
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SdkMessageFrameImplCopyWith<_$SdkMessageFrameImpl> get copyWith =>
      __$$SdkMessageFrameImplCopyWithImpl<_$SdkMessageFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return sdkMessage(sessionId, message, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return sdkMessage?.call(sessionId, message, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (sdkMessage != null) {
      return sdkMessage(sessionId, message, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return sdkMessage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return sdkMessage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (sdkMessage != null) {
      return sdkMessage(this);
    }
    return orElse();
  }
}

abstract class SdkMessageFrame implements WsFrame {
  const factory SdkMessageFrame({
    required final String sessionId,
    required final Map<String, dynamic> message,
    required final int timestamp,
  }) = _$SdkMessageFrameImpl;

  String get sessionId;
  Map<String, dynamic> get message;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SdkMessageFrameImplCopyWith<_$SdkMessageFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SessionCreatedFrameImplCopyWith<$Res> {
  factory _$$SessionCreatedFrameImplCopyWith(
    _$SessionCreatedFrameImpl value,
    $Res Function(_$SessionCreatedFrameImpl) then,
  ) = __$$SessionCreatedFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String sessionId, Map<String, dynamic> config, int timestamp});
}

/// @nodoc
class __$$SessionCreatedFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$SessionCreatedFrameImpl>
    implements _$$SessionCreatedFrameImplCopyWith<$Res> {
  __$$SessionCreatedFrameImplCopyWithImpl(
    _$SessionCreatedFrameImpl _value,
    $Res Function(_$SessionCreatedFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? config = null,
    Object? timestamp = null,
  }) {
    return _then(
      _$SessionCreatedFrameImpl(
        sessionId:
            null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                    as String,
        config:
            null == config
                ? _value._config
                : config // ignore: cast_nullable_to_non_nullable
                    as Map<String, dynamic>,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$SessionCreatedFrameImpl implements SessionCreatedFrame {
  const _$SessionCreatedFrameImpl({
    required this.sessionId,
    required final Map<String, dynamic> config,
    required this.timestamp,
  }) : _config = config;

  @override
  final String sessionId;
  final Map<String, dynamic> _config;
  @override
  Map<String, dynamic> get config {
    if (_config is EqualUnmodifiableMapView) return _config;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_config);
  }

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.sessionCreated(sessionId: $sessionId, config: $config, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionCreatedFrameImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            const DeepCollectionEquality().equals(other._config, _config) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    const DeepCollectionEquality().hash(_config),
    timestamp,
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionCreatedFrameImplCopyWith<_$SessionCreatedFrameImpl> get copyWith =>
      __$$SessionCreatedFrameImplCopyWithImpl<_$SessionCreatedFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return sessionCreated(sessionId, config, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return sessionCreated?.call(sessionId, config, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (sessionCreated != null) {
      return sessionCreated(sessionId, config, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return sessionCreated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return sessionCreated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (sessionCreated != null) {
      return sessionCreated(this);
    }
    return orElse();
  }
}

abstract class SessionCreatedFrame implements WsFrame {
  const factory SessionCreatedFrame({
    required final String sessionId,
    required final Map<String, dynamic> config,
    required final int timestamp,
  }) = _$SessionCreatedFrameImpl;

  String get sessionId;
  Map<String, dynamic> get config;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionCreatedFrameImplCopyWith<_$SessionCreatedFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SessionEndedFrameImplCopyWith<$Res> {
  factory _$$SessionEndedFrameImplCopyWith(
    _$SessionEndedFrameImpl value,
    $Res Function(_$SessionEndedFrameImpl) then,
  ) = __$$SessionEndedFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String sessionId, Map<String, dynamic> result, int timestamp});
}

/// @nodoc
class __$$SessionEndedFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$SessionEndedFrameImpl>
    implements _$$SessionEndedFrameImplCopyWith<$Res> {
  __$$SessionEndedFrameImplCopyWithImpl(
    _$SessionEndedFrameImpl _value,
    $Res Function(_$SessionEndedFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? result = null,
    Object? timestamp = null,
  }) {
    return _then(
      _$SessionEndedFrameImpl(
        sessionId:
            null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                    as String,
        result:
            null == result
                ? _value._result
                : result // ignore: cast_nullable_to_non_nullable
                    as Map<String, dynamic>,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$SessionEndedFrameImpl implements SessionEndedFrame {
  const _$SessionEndedFrameImpl({
    required this.sessionId,
    required final Map<String, dynamic> result,
    required this.timestamp,
  }) : _result = result;

  @override
  final String sessionId;
  final Map<String, dynamic> _result;
  @override
  Map<String, dynamic> get result {
    if (_result is EqualUnmodifiableMapView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_result);
  }

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.sessionEnded(sessionId: $sessionId, result: $result, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionEndedFrameImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            const DeepCollectionEquality().equals(other._result, _result) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    const DeepCollectionEquality().hash(_result),
    timestamp,
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionEndedFrameImplCopyWith<_$SessionEndedFrameImpl> get copyWith =>
      __$$SessionEndedFrameImplCopyWithImpl<_$SessionEndedFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return sessionEnded(sessionId, result, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return sessionEnded?.call(sessionId, result, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (sessionEnded != null) {
      return sessionEnded(sessionId, result, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return sessionEnded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return sessionEnded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (sessionEnded != null) {
      return sessionEnded(this);
    }
    return orElse();
  }
}

abstract class SessionEndedFrame implements WsFrame {
  const factory SessionEndedFrame({
    required final String sessionId,
    required final Map<String, dynamic> result,
    required final int timestamp,
  }) = _$SessionEndedFrameImpl;

  String get sessionId;
  Map<String, dynamic> get result;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionEndedFrameImplCopyWith<_$SessionEndedFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SessionListFrameImplCopyWith<$Res> {
  factory _$$SessionListFrameImplCopyWith(
    _$SessionListFrameImpl value,
    $Res Function(_$SessionListFrameImpl) then,
  ) = __$$SessionListFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<Map<String, dynamic>> sessions, int timestamp});
}

/// @nodoc
class __$$SessionListFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$SessionListFrameImpl>
    implements _$$SessionListFrameImplCopyWith<$Res> {
  __$$SessionListFrameImplCopyWithImpl(
    _$SessionListFrameImpl _value,
    $Res Function(_$SessionListFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sessions = null, Object? timestamp = null}) {
    return _then(
      _$SessionListFrameImpl(
        sessions:
            null == sessions
                ? _value._sessions
                : sessions // ignore: cast_nullable_to_non_nullable
                    as List<Map<String, dynamic>>,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$SessionListFrameImpl implements SessionListFrame {
  const _$SessionListFrameImpl({
    required final List<Map<String, dynamic>> sessions,
    required this.timestamp,
  }) : _sessions = sessions;

  final List<Map<String, dynamic>> _sessions;
  @override
  List<Map<String, dynamic>> get sessions {
    if (_sessions is EqualUnmodifiableListView) return _sessions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sessions);
  }

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.sessionList(sessions: $sessions, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionListFrameImpl &&
            const DeepCollectionEquality().equals(other._sessions, _sessions) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_sessions),
    timestamp,
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionListFrameImplCopyWith<_$SessionListFrameImpl> get copyWith =>
      __$$SessionListFrameImplCopyWithImpl<_$SessionListFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return sessionList(sessions, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return sessionList?.call(sessions, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (sessionList != null) {
      return sessionList(sessions, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return sessionList(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return sessionList?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (sessionList != null) {
      return sessionList(this);
    }
    return orElse();
  }
}

abstract class SessionListFrame implements WsFrame {
  const factory SessionListFrame({
    required final List<Map<String, dynamic>> sessions,
    required final int timestamp,
  }) = _$SessionListFrameImpl;

  List<Map<String, dynamic>> get sessions;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionListFrameImplCopyWith<_$SessionListFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AgentTreeUpdateFrameImplCopyWith<$Res> {
  factory _$$AgentTreeUpdateFrameImplCopyWith(
    _$AgentTreeUpdateFrameImpl value,
    $Res Function(_$AgentTreeUpdateFrameImpl) then,
  ) = __$$AgentTreeUpdateFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String sessionId, Map<String, dynamic> tree, int timestamp});
}

/// @nodoc
class __$$AgentTreeUpdateFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$AgentTreeUpdateFrameImpl>
    implements _$$AgentTreeUpdateFrameImplCopyWith<$Res> {
  __$$AgentTreeUpdateFrameImplCopyWithImpl(
    _$AgentTreeUpdateFrameImpl _value,
    $Res Function(_$AgentTreeUpdateFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? tree = null,
    Object? timestamp = null,
  }) {
    return _then(
      _$AgentTreeUpdateFrameImpl(
        sessionId:
            null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                    as String,
        tree:
            null == tree
                ? _value._tree
                : tree // ignore: cast_nullable_to_non_nullable
                    as Map<String, dynamic>,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$AgentTreeUpdateFrameImpl implements AgentTreeUpdateFrame {
  const _$AgentTreeUpdateFrameImpl({
    required this.sessionId,
    required final Map<String, dynamic> tree,
    required this.timestamp,
  }) : _tree = tree;

  @override
  final String sessionId;
  final Map<String, dynamic> _tree;
  @override
  Map<String, dynamic> get tree {
    if (_tree is EqualUnmodifiableMapView) return _tree;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_tree);
  }

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.agentTreeUpdate(sessionId: $sessionId, tree: $tree, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AgentTreeUpdateFrameImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            const DeepCollectionEquality().equals(other._tree, _tree) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    const DeepCollectionEquality().hash(_tree),
    timestamp,
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AgentTreeUpdateFrameImplCopyWith<_$AgentTreeUpdateFrameImpl>
  get copyWith =>
      __$$AgentTreeUpdateFrameImplCopyWithImpl<_$AgentTreeUpdateFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return agentTreeUpdate(sessionId, tree, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return agentTreeUpdate?.call(sessionId, tree, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (agentTreeUpdate != null) {
      return agentTreeUpdate(sessionId, tree, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return agentTreeUpdate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return agentTreeUpdate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (agentTreeUpdate != null) {
      return agentTreeUpdate(this);
    }
    return orElse();
  }
}

abstract class AgentTreeUpdateFrame implements WsFrame {
  const factory AgentTreeUpdateFrame({
    required final String sessionId,
    required final Map<String, dynamic> tree,
    required final int timestamp,
  }) = _$AgentTreeUpdateFrameImpl;

  String get sessionId;
  Map<String, dynamic> get tree;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AgentTreeUpdateFrameImplCopyWith<_$AgentTreeUpdateFrameImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CostUpdateFrameImplCopyWith<$Res> {
  factory _$$CostUpdateFrameImplCopyWith(
    _$CostUpdateFrameImpl value,
    $Res Function(_$CostUpdateFrameImpl) then,
  ) = __$$CostUpdateFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String sessionId, Map<String, dynamic> cost, int timestamp});
}

/// @nodoc
class __$$CostUpdateFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$CostUpdateFrameImpl>
    implements _$$CostUpdateFrameImplCopyWith<$Res> {
  __$$CostUpdateFrameImplCopyWithImpl(
    _$CostUpdateFrameImpl _value,
    $Res Function(_$CostUpdateFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? cost = null,
    Object? timestamp = null,
  }) {
    return _then(
      _$CostUpdateFrameImpl(
        sessionId:
            null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                    as String,
        cost:
            null == cost
                ? _value._cost
                : cost // ignore: cast_nullable_to_non_nullable
                    as Map<String, dynamic>,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$CostUpdateFrameImpl implements CostUpdateFrame {
  const _$CostUpdateFrameImpl({
    required this.sessionId,
    required final Map<String, dynamic> cost,
    required this.timestamp,
  }) : _cost = cost;

  @override
  final String sessionId;
  final Map<String, dynamic> _cost;
  @override
  Map<String, dynamic> get cost {
    if (_cost is EqualUnmodifiableMapView) return _cost;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_cost);
  }

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.costUpdate(sessionId: $sessionId, cost: $cost, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CostUpdateFrameImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            const DeepCollectionEquality().equals(other._cost, _cost) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    const DeepCollectionEquality().hash(_cost),
    timestamp,
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CostUpdateFrameImplCopyWith<_$CostUpdateFrameImpl> get copyWith =>
      __$$CostUpdateFrameImplCopyWithImpl<_$CostUpdateFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return costUpdate(sessionId, cost, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return costUpdate?.call(sessionId, cost, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (costUpdate != null) {
      return costUpdate(sessionId, cost, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return costUpdate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return costUpdate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (costUpdate != null) {
      return costUpdate(this);
    }
    return orElse();
  }
}

abstract class CostUpdateFrame implements WsFrame {
  const factory CostUpdateFrame({
    required final String sessionId,
    required final Map<String, dynamic> cost,
    required final int timestamp,
  }) = _$CostUpdateFrameImpl;

  String get sessionId;
  Map<String, dynamic> get cost;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CostUpdateFrameImplCopyWith<_$CostUpdateFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToolCallUpdateFrameImplCopyWith<$Res> {
  factory _$$ToolCallUpdateFrameImplCopyWith(
    _$ToolCallUpdateFrameImpl value,
    $Res Function(_$ToolCallUpdateFrameImpl) then,
  ) = __$$ToolCallUpdateFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String sessionId, Map<String, dynamic> toolCall, int timestamp});
}

/// @nodoc
class __$$ToolCallUpdateFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$ToolCallUpdateFrameImpl>
    implements _$$ToolCallUpdateFrameImplCopyWith<$Res> {
  __$$ToolCallUpdateFrameImplCopyWithImpl(
    _$ToolCallUpdateFrameImpl _value,
    $Res Function(_$ToolCallUpdateFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? toolCall = null,
    Object? timestamp = null,
  }) {
    return _then(
      _$ToolCallUpdateFrameImpl(
        sessionId:
            null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                    as String,
        toolCall:
            null == toolCall
                ? _value._toolCall
                : toolCall // ignore: cast_nullable_to_non_nullable
                    as Map<String, dynamic>,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$ToolCallUpdateFrameImpl implements ToolCallUpdateFrame {
  const _$ToolCallUpdateFrameImpl({
    required this.sessionId,
    required final Map<String, dynamic> toolCall,
    required this.timestamp,
  }) : _toolCall = toolCall;

  @override
  final String sessionId;
  final Map<String, dynamic> _toolCall;
  @override
  Map<String, dynamic> get toolCall {
    if (_toolCall is EqualUnmodifiableMapView) return _toolCall;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_toolCall);
  }

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.toolCallUpdate(sessionId: $sessionId, toolCall: $toolCall, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToolCallUpdateFrameImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            const DeepCollectionEquality().equals(other._toolCall, _toolCall) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    const DeepCollectionEquality().hash(_toolCall),
    timestamp,
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToolCallUpdateFrameImplCopyWith<_$ToolCallUpdateFrameImpl> get copyWith =>
      __$$ToolCallUpdateFrameImplCopyWithImpl<_$ToolCallUpdateFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return toolCallUpdate(sessionId, toolCall, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return toolCallUpdate?.call(sessionId, toolCall, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (toolCallUpdate != null) {
      return toolCallUpdate(sessionId, toolCall, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return toolCallUpdate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return toolCallUpdate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (toolCallUpdate != null) {
      return toolCallUpdate(this);
    }
    return orElse();
  }
}

abstract class ToolCallUpdateFrame implements WsFrame {
  const factory ToolCallUpdateFrame({
    required final String sessionId,
    required final Map<String, dynamic> toolCall,
    required final int timestamp,
  }) = _$ToolCallUpdateFrameImpl;

  String get sessionId;
  Map<String, dynamic> get toolCall;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToolCallUpdateFrameImplCopyWith<_$ToolCallUpdateFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TaskUpdateFrameImplCopyWith<$Res> {
  factory _$$TaskUpdateFrameImplCopyWith(
    _$TaskUpdateFrameImpl value,
    $Res Function(_$TaskUpdateFrameImpl) then,
  ) = __$$TaskUpdateFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String sessionId,
    List<Map<String, dynamic>> tasks,
    int timestamp,
  });
}

/// @nodoc
class __$$TaskUpdateFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$TaskUpdateFrameImpl>
    implements _$$TaskUpdateFrameImplCopyWith<$Res> {
  __$$TaskUpdateFrameImplCopyWithImpl(
    _$TaskUpdateFrameImpl _value,
    $Res Function(_$TaskUpdateFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? tasks = null,
    Object? timestamp = null,
  }) {
    return _then(
      _$TaskUpdateFrameImpl(
        sessionId:
            null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                    as String,
        tasks:
            null == tasks
                ? _value._tasks
                : tasks // ignore: cast_nullable_to_non_nullable
                    as List<Map<String, dynamic>>,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$TaskUpdateFrameImpl implements TaskUpdateFrame {
  const _$TaskUpdateFrameImpl({
    required this.sessionId,
    required final List<Map<String, dynamic>> tasks,
    required this.timestamp,
  }) : _tasks = tasks;

  @override
  final String sessionId;
  final List<Map<String, dynamic>> _tasks;
  @override
  List<Map<String, dynamic>> get tasks {
    if (_tasks is EqualUnmodifiableListView) return _tasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tasks);
  }

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.taskUpdate(sessionId: $sessionId, tasks: $tasks, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskUpdateFrameImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            const DeepCollectionEquality().equals(other._tasks, _tasks) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    const DeepCollectionEquality().hash(_tasks),
    timestamp,
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskUpdateFrameImplCopyWith<_$TaskUpdateFrameImpl> get copyWith =>
      __$$TaskUpdateFrameImplCopyWithImpl<_$TaskUpdateFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return taskUpdate(sessionId, tasks, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return taskUpdate?.call(sessionId, tasks, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (taskUpdate != null) {
      return taskUpdate(sessionId, tasks, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return taskUpdate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return taskUpdate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (taskUpdate != null) {
      return taskUpdate(this);
    }
    return orElse();
  }
}

abstract class TaskUpdateFrame implements WsFrame {
  const factory TaskUpdateFrame({
    required final String sessionId,
    required final List<Map<String, dynamic>> tasks,
    required final int timestamp,
  }) = _$TaskUpdateFrameImpl;

  String get sessionId;
  List<Map<String, dynamic>> get tasks;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskUpdateFrameImplCopyWith<_$TaskUpdateFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RateLimitUpdateFrameImplCopyWith<$Res> {
  factory _$$RateLimitUpdateFrameImplCopyWith(
    _$RateLimitUpdateFrameImpl value,
    $Res Function(_$RateLimitUpdateFrameImpl) then,
  ) = __$$RateLimitUpdateFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String sessionId, Map<String, dynamic> rateLimit, int timestamp});
}

/// @nodoc
class __$$RateLimitUpdateFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$RateLimitUpdateFrameImpl>
    implements _$$RateLimitUpdateFrameImplCopyWith<$Res> {
  __$$RateLimitUpdateFrameImplCopyWithImpl(
    _$RateLimitUpdateFrameImpl _value,
    $Res Function(_$RateLimitUpdateFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? rateLimit = null,
    Object? timestamp = null,
  }) {
    return _then(
      _$RateLimitUpdateFrameImpl(
        sessionId:
            null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                    as String,
        rateLimit:
            null == rateLimit
                ? _value._rateLimit
                : rateLimit // ignore: cast_nullable_to_non_nullable
                    as Map<String, dynamic>,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$RateLimitUpdateFrameImpl implements RateLimitUpdateFrame {
  const _$RateLimitUpdateFrameImpl({
    required this.sessionId,
    required final Map<String, dynamic> rateLimit,
    required this.timestamp,
  }) : _rateLimit = rateLimit;

  @override
  final String sessionId;
  final Map<String, dynamic> _rateLimit;
  @override
  Map<String, dynamic> get rateLimit {
    if (_rateLimit is EqualUnmodifiableMapView) return _rateLimit;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_rateLimit);
  }

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.rateLimitUpdate(sessionId: $sessionId, rateLimit: $rateLimit, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RateLimitUpdateFrameImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            const DeepCollectionEquality().equals(
              other._rateLimit,
              _rateLimit,
            ) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    const DeepCollectionEquality().hash(_rateLimit),
    timestamp,
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RateLimitUpdateFrameImplCopyWith<_$RateLimitUpdateFrameImpl>
  get copyWith =>
      __$$RateLimitUpdateFrameImplCopyWithImpl<_$RateLimitUpdateFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return rateLimitUpdate(sessionId, rateLimit, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return rateLimitUpdate?.call(sessionId, rateLimit, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (rateLimitUpdate != null) {
      return rateLimitUpdate(sessionId, rateLimit, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return rateLimitUpdate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return rateLimitUpdate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (rateLimitUpdate != null) {
      return rateLimitUpdate(this);
    }
    return orElse();
  }
}

abstract class RateLimitUpdateFrame implements WsFrame {
  const factory RateLimitUpdateFrame({
    required final String sessionId,
    required final Map<String, dynamic> rateLimit,
    required final int timestamp,
  }) = _$RateLimitUpdateFrameImpl;

  String get sessionId;
  Map<String, dynamic> get rateLimit;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RateLimitUpdateFrameImplCopyWith<_$RateLimitUpdateFrameImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorFrameImplCopyWith<$Res> {
  factory _$$ErrorFrameImplCopyWith(
    _$ErrorFrameImpl value,
    $Res Function(_$ErrorFrameImpl) then,
  ) = __$$ErrorFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String code, String message, int timestamp});
}

/// @nodoc
class __$$ErrorFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$ErrorFrameImpl>
    implements _$$ErrorFrameImplCopyWith<$Res> {
  __$$ErrorFrameImplCopyWithImpl(
    _$ErrorFrameImpl _value,
    $Res Function(_$ErrorFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? timestamp = null,
  }) {
    return _then(
      _$ErrorFrameImpl(
        code:
            null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                    as String,
        message:
            null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                    as String,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$ErrorFrameImpl implements ErrorFrame {
  const _$ErrorFrameImpl({
    required this.code,
    required this.message,
    required this.timestamp,
  });

  @override
  final String code;
  @override
  final String message;
  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.error(code: $code, message: $message, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorFrameImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, message, timestamp);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorFrameImplCopyWith<_$ErrorFrameImpl> get copyWith =>
      __$$ErrorFrameImplCopyWithImpl<_$ErrorFrameImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return error(code, message, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return error?.call(code, message, timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(code, message, timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class ErrorFrame implements WsFrame {
  const factory ErrorFrame({
    required final String code,
    required final String message,
    required final int timestamp,
  }) = _$ErrorFrameImpl;

  String get code;
  String get message;
  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorFrameImplCopyWith<_$ErrorFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HeartbeatFrameImplCopyWith<$Res> {
  factory _$$HeartbeatFrameImplCopyWith(
    _$HeartbeatFrameImpl value,
    $Res Function(_$HeartbeatFrameImpl) then,
  ) = __$$HeartbeatFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int timestamp});
}

/// @nodoc
class __$$HeartbeatFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$HeartbeatFrameImpl>
    implements _$$HeartbeatFrameImplCopyWith<$Res> {
  __$$HeartbeatFrameImplCopyWithImpl(
    _$HeartbeatFrameImpl _value,
    $Res Function(_$HeartbeatFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? timestamp = null}) {
    return _then(
      _$HeartbeatFrameImpl(
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$HeartbeatFrameImpl implements HeartbeatFrame {
  const _$HeartbeatFrameImpl({required this.timestamp});

  @override
  final int timestamp;

  @override
  String toString() {
    return 'WsFrame.heartbeat(timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HeartbeatFrameImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, timestamp);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HeartbeatFrameImplCopyWith<_$HeartbeatFrameImpl> get copyWith =>
      __$$HeartbeatFrameImplCopyWithImpl<_$HeartbeatFrameImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return heartbeat(timestamp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return heartbeat?.call(timestamp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
    TResult Function(String rawType, Map<String, dynamic>? data)? unknown,
    required TResult orElse(),
  }) {
    if (heartbeat != null) {
      return heartbeat(timestamp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return heartbeat(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return heartbeat?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (heartbeat != null) {
      return heartbeat(this);
    }
    return orElse();
  }
}

abstract class HeartbeatFrame implements WsFrame {
  const factory HeartbeatFrame({required final int timestamp}) =
      _$HeartbeatFrameImpl;

  int get timestamp;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HeartbeatFrameImplCopyWith<_$HeartbeatFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnknownFrameImplCopyWith<$Res> {
  factory _$$UnknownFrameImplCopyWith(
    _$UnknownFrameImpl value,
    $Res Function(_$UnknownFrameImpl) then,
  ) = __$$UnknownFrameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String rawType, Map<String, dynamic>? data});
}

/// @nodoc
class __$$UnknownFrameImplCopyWithImpl<$Res>
    extends _$WsFrameCopyWithImpl<$Res, _$UnknownFrameImpl>
    implements _$$UnknownFrameImplCopyWith<$Res> {
  __$$UnknownFrameImplCopyWithImpl(
    _$UnknownFrameImpl _value,
    $Res Function(_$UnknownFrameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rawType = null, Object? data = freezed}) {
    return _then(
      _$UnknownFrameImpl(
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

class _$UnknownFrameImpl implements UnknownFrame {
  const _$UnknownFrameImpl({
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
    return 'WsFrame.unknown(rawType: $rawType, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnknownFrameImpl &&
            (identical(other.rawType, rawType) || other.rawType == rawType) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    rawType,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnknownFrameImplCopyWith<_$UnknownFrameImpl> get copyWith =>
      __$$UnknownFrameImplCopyWithImpl<_$UnknownFrameImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )
    sdkMessage,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )
    sessionCreated,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )
    sessionEnded,
    required TResult Function(
      List<Map<String, dynamic>> sessions,
      int timestamp,
    )
    sessionList,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )
    agentTreeUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )
    costUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )
    toolCallUpdate,
    required TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )
    taskUpdate,
    required TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )
    rateLimitUpdate,
    required TResult Function(String code, String message, int timestamp) error,
    required TResult Function(int timestamp) heartbeat,
    required TResult Function(String rawType, Map<String, dynamic>? data)
    unknown,
  }) {
    return unknown(rawType, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult? Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult? Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult? Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult? Function(String code, String message, int timestamp)? error,
    TResult? Function(int timestamp)? heartbeat,
    TResult? Function(String rawType, Map<String, dynamic>? data)? unknown,
  }) {
    return unknown?.call(rawType, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String sessionId,
      Map<String, dynamic> message,
      int timestamp,
    )?
    sdkMessage,
    TResult Function(
      String sessionId,
      Map<String, dynamic> config,
      int timestamp,
    )?
    sessionCreated,
    TResult Function(
      String sessionId,
      Map<String, dynamic> result,
      int timestamp,
    )?
    sessionEnded,
    TResult Function(List<Map<String, dynamic>> sessions, int timestamp)?
    sessionList,
    TResult Function(
      String sessionId,
      Map<String, dynamic> tree,
      int timestamp,
    )?
    agentTreeUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> cost,
      int timestamp,
    )?
    costUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> toolCall,
      int timestamp,
    )?
    toolCallUpdate,
    TResult Function(
      String sessionId,
      List<Map<String, dynamic>> tasks,
      int timestamp,
    )?
    taskUpdate,
    TResult Function(
      String sessionId,
      Map<String, dynamic> rateLimit,
      int timestamp,
    )?
    rateLimitUpdate,
    TResult Function(String code, String message, int timestamp)? error,
    TResult Function(int timestamp)? heartbeat,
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
    required TResult Function(SdkMessageFrame value) sdkMessage,
    required TResult Function(SessionCreatedFrame value) sessionCreated,
    required TResult Function(SessionEndedFrame value) sessionEnded,
    required TResult Function(SessionListFrame value) sessionList,
    required TResult Function(AgentTreeUpdateFrame value) agentTreeUpdate,
    required TResult Function(CostUpdateFrame value) costUpdate,
    required TResult Function(ToolCallUpdateFrame value) toolCallUpdate,
    required TResult Function(TaskUpdateFrame value) taskUpdate,
    required TResult Function(RateLimitUpdateFrame value) rateLimitUpdate,
    required TResult Function(ErrorFrame value) error,
    required TResult Function(HeartbeatFrame value) heartbeat,
    required TResult Function(UnknownFrame value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SdkMessageFrame value)? sdkMessage,
    TResult? Function(SessionCreatedFrame value)? sessionCreated,
    TResult? Function(SessionEndedFrame value)? sessionEnded,
    TResult? Function(SessionListFrame value)? sessionList,
    TResult? Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult? Function(CostUpdateFrame value)? costUpdate,
    TResult? Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult? Function(TaskUpdateFrame value)? taskUpdate,
    TResult? Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult? Function(ErrorFrame value)? error,
    TResult? Function(HeartbeatFrame value)? heartbeat,
    TResult? Function(UnknownFrame value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SdkMessageFrame value)? sdkMessage,
    TResult Function(SessionCreatedFrame value)? sessionCreated,
    TResult Function(SessionEndedFrame value)? sessionEnded,
    TResult Function(SessionListFrame value)? sessionList,
    TResult Function(AgentTreeUpdateFrame value)? agentTreeUpdate,
    TResult Function(CostUpdateFrame value)? costUpdate,
    TResult Function(ToolCallUpdateFrame value)? toolCallUpdate,
    TResult Function(TaskUpdateFrame value)? taskUpdate,
    TResult Function(RateLimitUpdateFrame value)? rateLimitUpdate,
    TResult Function(ErrorFrame value)? error,
    TResult Function(HeartbeatFrame value)? heartbeat,
    TResult Function(UnknownFrame value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class UnknownFrame implements WsFrame {
  const factory UnknownFrame({
    required final String rawType,
    final Map<String, dynamic>? data,
  }) = _$UnknownFrameImpl;

  String get rawType;
  Map<String, dynamic>? get data;

  /// Create a copy of WsFrame
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnknownFrameImplCopyWith<_$UnknownFrameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
