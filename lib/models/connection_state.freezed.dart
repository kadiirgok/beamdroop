// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ConnectionState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function(String targetPeerId) connecting,
    required TResult Function(
            String remotePeerId, String myPeerId, String sixDigitCode)
        connected,
    required TResult Function(String message) error,
    required TResult Function() initializing,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function(String targetPeerId)? connecting,
    TResult? Function(
            String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult? Function(String message)? error,
    TResult? Function()? initializing,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function(String targetPeerId)? connecting,
    TResult Function(String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult Function(String message)? error,
    TResult Function()? initializing,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectionStateDisconnected value) disconnected,
    required TResult Function(ConnectionStateConnecting value) connecting,
    required TResult Function(ConnectionStateConnected value) connected,
    required TResult Function(ConnectionStateError value) error,
    required TResult Function(ConnectionStateInitializing value) initializing,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectionStateDisconnected value)? disconnected,
    TResult? Function(ConnectionStateConnecting value)? connecting,
    TResult? Function(ConnectionStateConnected value)? connected,
    TResult? Function(ConnectionStateError value)? error,
    TResult? Function(ConnectionStateInitializing value)? initializing,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectionStateDisconnected value)? disconnected,
    TResult Function(ConnectionStateConnecting value)? connecting,
    TResult Function(ConnectionStateConnected value)? connected,
    TResult Function(ConnectionStateError value)? error,
    TResult Function(ConnectionStateInitializing value)? initializing,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConnectionStateCopyWith<$Res> {
  factory $ConnectionStateCopyWith(
          ConnectionState value, $Res Function(ConnectionState) then) =
      _$ConnectionStateCopyWithImpl<$Res, ConnectionState>;
}

/// @nodoc
class _$ConnectionStateCopyWithImpl<$Res, $Val extends ConnectionState>
    implements $ConnectionStateCopyWith<$Res> {
  _$ConnectionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ConnectionStateDisconnectedImplCopyWith<$Res> {
  factory _$$ConnectionStateDisconnectedImplCopyWith(
          _$ConnectionStateDisconnectedImpl value,
          $Res Function(_$ConnectionStateDisconnectedImpl) then) =
      __$$ConnectionStateDisconnectedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConnectionStateDisconnectedImplCopyWithImpl<$Res>
    extends _$ConnectionStateCopyWithImpl<$Res,
        _$ConnectionStateDisconnectedImpl>
    implements _$$ConnectionStateDisconnectedImplCopyWith<$Res> {
  __$$ConnectionStateDisconnectedImplCopyWithImpl(
      _$ConnectionStateDisconnectedImpl _value,
      $Res Function(_$ConnectionStateDisconnectedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConnectionStateDisconnectedImpl implements ConnectionStateDisconnected {
  const _$ConnectionStateDisconnectedImpl();

  @override
  String toString() {
    return 'ConnectionState.disconnected()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectionStateDisconnectedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function(String targetPeerId) connecting,
    required TResult Function(
            String remotePeerId, String myPeerId, String sixDigitCode)
        connected,
    required TResult Function(String message) error,
    required TResult Function() initializing,
  }) {
    return disconnected();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function(String targetPeerId)? connecting,
    TResult? Function(
            String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult? Function(String message)? error,
    TResult? Function()? initializing,
  }) {
    return disconnected?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function(String targetPeerId)? connecting,
    TResult Function(String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult Function(String message)? error,
    TResult Function()? initializing,
    required TResult orElse(),
  }) {
    if (disconnected != null) {
      return disconnected();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectionStateDisconnected value) disconnected,
    required TResult Function(ConnectionStateConnecting value) connecting,
    required TResult Function(ConnectionStateConnected value) connected,
    required TResult Function(ConnectionStateError value) error,
    required TResult Function(ConnectionStateInitializing value) initializing,
  }) {
    return disconnected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectionStateDisconnected value)? disconnected,
    TResult? Function(ConnectionStateConnecting value)? connecting,
    TResult? Function(ConnectionStateConnected value)? connected,
    TResult? Function(ConnectionStateError value)? error,
    TResult? Function(ConnectionStateInitializing value)? initializing,
  }) {
    return disconnected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectionStateDisconnected value)? disconnected,
    TResult Function(ConnectionStateConnecting value)? connecting,
    TResult Function(ConnectionStateConnected value)? connected,
    TResult Function(ConnectionStateError value)? error,
    TResult Function(ConnectionStateInitializing value)? initializing,
    required TResult orElse(),
  }) {
    if (disconnected != null) {
      return disconnected(this);
    }
    return orElse();
  }
}

abstract class ConnectionStateDisconnected implements ConnectionState {
  const factory ConnectionStateDisconnected() =
      _$ConnectionStateDisconnectedImpl;
}

/// @nodoc
abstract class _$$ConnectionStateConnectingImplCopyWith<$Res> {
  factory _$$ConnectionStateConnectingImplCopyWith(
          _$ConnectionStateConnectingImpl value,
          $Res Function(_$ConnectionStateConnectingImpl) then) =
      __$$ConnectionStateConnectingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String targetPeerId});
}

/// @nodoc
class __$$ConnectionStateConnectingImplCopyWithImpl<$Res>
    extends _$ConnectionStateCopyWithImpl<$Res, _$ConnectionStateConnectingImpl>
    implements _$$ConnectionStateConnectingImplCopyWith<$Res> {
  __$$ConnectionStateConnectingImplCopyWithImpl(
      _$ConnectionStateConnectingImpl _value,
      $Res Function(_$ConnectionStateConnectingImpl) _then)
      : super(_value, _then);

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetPeerId = null,
  }) {
    return _then(_$ConnectionStateConnectingImpl(
      targetPeerId: null == targetPeerId
          ? _value.targetPeerId
          : targetPeerId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ConnectionStateConnectingImpl implements ConnectionStateConnecting {
  const _$ConnectionStateConnectingImpl({required this.targetPeerId});

  @override
  final String targetPeerId;

  @override
  String toString() {
    return 'ConnectionState.connecting(targetPeerId: $targetPeerId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectionStateConnectingImpl &&
            (identical(other.targetPeerId, targetPeerId) ||
                other.targetPeerId == targetPeerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, targetPeerId);

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConnectionStateConnectingImplCopyWith<_$ConnectionStateConnectingImpl>
      get copyWith => __$$ConnectionStateConnectingImplCopyWithImpl<
          _$ConnectionStateConnectingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function(String targetPeerId) connecting,
    required TResult Function(
            String remotePeerId, String myPeerId, String sixDigitCode)
        connected,
    required TResult Function(String message) error,
    required TResult Function() initializing,
  }) {
    return connecting(targetPeerId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function(String targetPeerId)? connecting,
    TResult? Function(
            String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult? Function(String message)? error,
    TResult? Function()? initializing,
  }) {
    return connecting?.call(targetPeerId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function(String targetPeerId)? connecting,
    TResult Function(String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult Function(String message)? error,
    TResult Function()? initializing,
    required TResult orElse(),
  }) {
    if (connecting != null) {
      return connecting(targetPeerId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectionStateDisconnected value) disconnected,
    required TResult Function(ConnectionStateConnecting value) connecting,
    required TResult Function(ConnectionStateConnected value) connected,
    required TResult Function(ConnectionStateError value) error,
    required TResult Function(ConnectionStateInitializing value) initializing,
  }) {
    return connecting(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectionStateDisconnected value)? disconnected,
    TResult? Function(ConnectionStateConnecting value)? connecting,
    TResult? Function(ConnectionStateConnected value)? connected,
    TResult? Function(ConnectionStateError value)? error,
    TResult? Function(ConnectionStateInitializing value)? initializing,
  }) {
    return connecting?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectionStateDisconnected value)? disconnected,
    TResult Function(ConnectionStateConnecting value)? connecting,
    TResult Function(ConnectionStateConnected value)? connected,
    TResult Function(ConnectionStateError value)? error,
    TResult Function(ConnectionStateInitializing value)? initializing,
    required TResult orElse(),
  }) {
    if (connecting != null) {
      return connecting(this);
    }
    return orElse();
  }
}

abstract class ConnectionStateConnecting implements ConnectionState {
  const factory ConnectionStateConnecting(
      {required final String targetPeerId}) = _$ConnectionStateConnectingImpl;

  String get targetPeerId;

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConnectionStateConnectingImplCopyWith<_$ConnectionStateConnectingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConnectionStateConnectedImplCopyWith<$Res> {
  factory _$$ConnectionStateConnectedImplCopyWith(
          _$ConnectionStateConnectedImpl value,
          $Res Function(_$ConnectionStateConnectedImpl) then) =
      __$$ConnectionStateConnectedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String remotePeerId, String myPeerId, String sixDigitCode});
}

/// @nodoc
class __$$ConnectionStateConnectedImplCopyWithImpl<$Res>
    extends _$ConnectionStateCopyWithImpl<$Res, _$ConnectionStateConnectedImpl>
    implements _$$ConnectionStateConnectedImplCopyWith<$Res> {
  __$$ConnectionStateConnectedImplCopyWithImpl(
      _$ConnectionStateConnectedImpl _value,
      $Res Function(_$ConnectionStateConnectedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? remotePeerId = null,
    Object? myPeerId = null,
    Object? sixDigitCode = null,
  }) {
    return _then(_$ConnectionStateConnectedImpl(
      remotePeerId: null == remotePeerId
          ? _value.remotePeerId
          : remotePeerId // ignore: cast_nullable_to_non_nullable
              as String,
      myPeerId: null == myPeerId
          ? _value.myPeerId
          : myPeerId // ignore: cast_nullable_to_non_nullable
              as String,
      sixDigitCode: null == sixDigitCode
          ? _value.sixDigitCode
          : sixDigitCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ConnectionStateConnectedImpl implements ConnectionStateConnected {
  const _$ConnectionStateConnectedImpl(
      {required this.remotePeerId,
      required this.myPeerId,
      required this.sixDigitCode});

  @override
  final String remotePeerId;
  @override
  final String myPeerId;
  @override
  final String sixDigitCode;

  @override
  String toString() {
    return 'ConnectionState.connected(remotePeerId: $remotePeerId, myPeerId: $myPeerId, sixDigitCode: $sixDigitCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectionStateConnectedImpl &&
            (identical(other.remotePeerId, remotePeerId) ||
                other.remotePeerId == remotePeerId) &&
            (identical(other.myPeerId, myPeerId) ||
                other.myPeerId == myPeerId) &&
            (identical(other.sixDigitCode, sixDigitCode) ||
                other.sixDigitCode == sixDigitCode));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, remotePeerId, myPeerId, sixDigitCode);

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConnectionStateConnectedImplCopyWith<_$ConnectionStateConnectedImpl>
      get copyWith => __$$ConnectionStateConnectedImplCopyWithImpl<
          _$ConnectionStateConnectedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function(String targetPeerId) connecting,
    required TResult Function(
            String remotePeerId, String myPeerId, String sixDigitCode)
        connected,
    required TResult Function(String message) error,
    required TResult Function() initializing,
  }) {
    return connected(remotePeerId, myPeerId, sixDigitCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function(String targetPeerId)? connecting,
    TResult? Function(
            String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult? Function(String message)? error,
    TResult? Function()? initializing,
  }) {
    return connected?.call(remotePeerId, myPeerId, sixDigitCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function(String targetPeerId)? connecting,
    TResult Function(String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult Function(String message)? error,
    TResult Function()? initializing,
    required TResult orElse(),
  }) {
    if (connected != null) {
      return connected(remotePeerId, myPeerId, sixDigitCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectionStateDisconnected value) disconnected,
    required TResult Function(ConnectionStateConnecting value) connecting,
    required TResult Function(ConnectionStateConnected value) connected,
    required TResult Function(ConnectionStateError value) error,
    required TResult Function(ConnectionStateInitializing value) initializing,
  }) {
    return connected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectionStateDisconnected value)? disconnected,
    TResult? Function(ConnectionStateConnecting value)? connecting,
    TResult? Function(ConnectionStateConnected value)? connected,
    TResult? Function(ConnectionStateError value)? error,
    TResult? Function(ConnectionStateInitializing value)? initializing,
  }) {
    return connected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectionStateDisconnected value)? disconnected,
    TResult Function(ConnectionStateConnecting value)? connecting,
    TResult Function(ConnectionStateConnected value)? connected,
    TResult Function(ConnectionStateError value)? error,
    TResult Function(ConnectionStateInitializing value)? initializing,
    required TResult orElse(),
  }) {
    if (connected != null) {
      return connected(this);
    }
    return orElse();
  }
}

abstract class ConnectionStateConnected implements ConnectionState {
  const factory ConnectionStateConnected(
      {required final String remotePeerId,
      required final String myPeerId,
      required final String sixDigitCode}) = _$ConnectionStateConnectedImpl;

  String get remotePeerId;
  String get myPeerId;
  String get sixDigitCode;

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConnectionStateConnectedImplCopyWith<_$ConnectionStateConnectedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConnectionStateErrorImplCopyWith<$Res> {
  factory _$$ConnectionStateErrorImplCopyWith(_$ConnectionStateErrorImpl value,
          $Res Function(_$ConnectionStateErrorImpl) then) =
      __$$ConnectionStateErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ConnectionStateErrorImplCopyWithImpl<$Res>
    extends _$ConnectionStateCopyWithImpl<$Res, _$ConnectionStateErrorImpl>
    implements _$$ConnectionStateErrorImplCopyWith<$Res> {
  __$$ConnectionStateErrorImplCopyWithImpl(_$ConnectionStateErrorImpl _value,
      $Res Function(_$ConnectionStateErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ConnectionStateErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ConnectionStateErrorImpl implements ConnectionStateError {
  const _$ConnectionStateErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'ConnectionState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectionStateErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConnectionStateErrorImplCopyWith<_$ConnectionStateErrorImpl>
      get copyWith =>
          __$$ConnectionStateErrorImplCopyWithImpl<_$ConnectionStateErrorImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function(String targetPeerId) connecting,
    required TResult Function(
            String remotePeerId, String myPeerId, String sixDigitCode)
        connected,
    required TResult Function(String message) error,
    required TResult Function() initializing,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function(String targetPeerId)? connecting,
    TResult? Function(
            String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult? Function(String message)? error,
    TResult? Function()? initializing,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function(String targetPeerId)? connecting,
    TResult Function(String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult Function(String message)? error,
    TResult Function()? initializing,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectionStateDisconnected value) disconnected,
    required TResult Function(ConnectionStateConnecting value) connecting,
    required TResult Function(ConnectionStateConnected value) connected,
    required TResult Function(ConnectionStateError value) error,
    required TResult Function(ConnectionStateInitializing value) initializing,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectionStateDisconnected value)? disconnected,
    TResult? Function(ConnectionStateConnecting value)? connecting,
    TResult? Function(ConnectionStateConnected value)? connected,
    TResult? Function(ConnectionStateError value)? error,
    TResult? Function(ConnectionStateInitializing value)? initializing,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectionStateDisconnected value)? disconnected,
    TResult Function(ConnectionStateConnecting value)? connecting,
    TResult Function(ConnectionStateConnected value)? connected,
    TResult Function(ConnectionStateError value)? error,
    TResult Function(ConnectionStateInitializing value)? initializing,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class ConnectionStateError implements ConnectionState {
  const factory ConnectionStateError({required final String message}) =
      _$ConnectionStateErrorImpl;

  String get message;

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConnectionStateErrorImplCopyWith<_$ConnectionStateErrorImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConnectionStateInitializingImplCopyWith<$Res> {
  factory _$$ConnectionStateInitializingImplCopyWith(
          _$ConnectionStateInitializingImpl value,
          $Res Function(_$ConnectionStateInitializingImpl) then) =
      __$$ConnectionStateInitializingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConnectionStateInitializingImplCopyWithImpl<$Res>
    extends _$ConnectionStateCopyWithImpl<$Res,
        _$ConnectionStateInitializingImpl>
    implements _$$ConnectionStateInitializingImplCopyWith<$Res> {
  __$$ConnectionStateInitializingImplCopyWithImpl(
      _$ConnectionStateInitializingImpl _value,
      $Res Function(_$ConnectionStateInitializingImpl) _then)
      : super(_value, _then);

  /// Create a copy of ConnectionState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConnectionStateInitializingImpl implements ConnectionStateInitializing {
  const _$ConnectionStateInitializingImpl();

  @override
  String toString() {
    return 'ConnectionState.initializing()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectionStateInitializingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() disconnected,
    required TResult Function(String targetPeerId) connecting,
    required TResult Function(
            String remotePeerId, String myPeerId, String sixDigitCode)
        connected,
    required TResult Function(String message) error,
    required TResult Function() initializing,
  }) {
    return initializing();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? disconnected,
    TResult? Function(String targetPeerId)? connecting,
    TResult? Function(
            String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult? Function(String message)? error,
    TResult? Function()? initializing,
  }) {
    return initializing?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? disconnected,
    TResult Function(String targetPeerId)? connecting,
    TResult Function(String remotePeerId, String myPeerId, String sixDigitCode)?
        connected,
    TResult Function(String message)? error,
    TResult Function()? initializing,
    required TResult orElse(),
  }) {
    if (initializing != null) {
      return initializing();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectionStateDisconnected value) disconnected,
    required TResult Function(ConnectionStateConnecting value) connecting,
    required TResult Function(ConnectionStateConnected value) connected,
    required TResult Function(ConnectionStateError value) error,
    required TResult Function(ConnectionStateInitializing value) initializing,
  }) {
    return initializing(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectionStateDisconnected value)? disconnected,
    TResult? Function(ConnectionStateConnecting value)? connecting,
    TResult? Function(ConnectionStateConnected value)? connected,
    TResult? Function(ConnectionStateError value)? error,
    TResult? Function(ConnectionStateInitializing value)? initializing,
  }) {
    return initializing?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectionStateDisconnected value)? disconnected,
    TResult Function(ConnectionStateConnecting value)? connecting,
    TResult Function(ConnectionStateConnected value)? connected,
    TResult Function(ConnectionStateError value)? error,
    TResult Function(ConnectionStateInitializing value)? initializing,
    required TResult orElse(),
  }) {
    if (initializing != null) {
      return initializing(this);
    }
    return orElse();
  }
}

abstract class ConnectionStateInitializing implements ConnectionState {
  const factory ConnectionStateInitializing() =
      _$ConnectionStateInitializingImpl;
}
