// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TransferState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String fileName, int totalBytes,
            int transferredBytes, DateTime startTime)
        transferring,
    required TResult Function(String fileName, int totalBytes,
            Duration duration, String? savedPath)
        completed,
    required TResult Function(String errorMessage) failed,
    required TResult Function(String fileName) preparingFile,
    required TResult Function(String fileName) verifying,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult? Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult? Function(String errorMessage)? failed,
    TResult? Function(String fileName)? preparingFile,
    TResult? Function(String fileName)? verifying,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult Function(String errorMessage)? failed,
    TResult Function(String fileName)? preparingFile,
    TResult Function(String fileName)? verifying,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferStateIdle value) idle,
    required TResult Function(TransferStateTransferring value) transferring,
    required TResult Function(TransferStateCompleted value) completed,
    required TResult Function(TransferStateFailed value) failed,
    required TResult Function(TransferStatePreparingFile value) preparingFile,
    required TResult Function(TransferStateVerifying value) verifying,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferStateIdle value)? idle,
    TResult? Function(TransferStateTransferring value)? transferring,
    TResult? Function(TransferStateCompleted value)? completed,
    TResult? Function(TransferStateFailed value)? failed,
    TResult? Function(TransferStatePreparingFile value)? preparingFile,
    TResult? Function(TransferStateVerifying value)? verifying,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferStateIdle value)? idle,
    TResult Function(TransferStateTransferring value)? transferring,
    TResult Function(TransferStateCompleted value)? completed,
    TResult Function(TransferStateFailed value)? failed,
    TResult Function(TransferStatePreparingFile value)? preparingFile,
    TResult Function(TransferStateVerifying value)? verifying,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferStateCopyWith<$Res> {
  factory $TransferStateCopyWith(
          TransferState value, $Res Function(TransferState) then) =
      _$TransferStateCopyWithImpl<$Res, TransferState>;
}

/// @nodoc
class _$TransferStateCopyWithImpl<$Res, $Val extends TransferState>
    implements $TransferStateCopyWith<$Res> {
  _$TransferStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$TransferStateIdleImplCopyWith<$Res> {
  factory _$$TransferStateIdleImplCopyWith(_$TransferStateIdleImpl value,
          $Res Function(_$TransferStateIdleImpl) then) =
      __$$TransferStateIdleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TransferStateIdleImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$TransferStateIdleImpl>
    implements _$$TransferStateIdleImplCopyWith<$Res> {
  __$$TransferStateIdleImplCopyWithImpl(_$TransferStateIdleImpl _value,
      $Res Function(_$TransferStateIdleImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TransferStateIdleImpl implements TransferStateIdle {
  const _$TransferStateIdleImpl();

  @override
  String toString() {
    return 'TransferState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TransferStateIdleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String fileName, int totalBytes,
            int transferredBytes, DateTime startTime)
        transferring,
    required TResult Function(String fileName, int totalBytes,
            Duration duration, String? savedPath)
        completed,
    required TResult Function(String errorMessage) failed,
    required TResult Function(String fileName) preparingFile,
    required TResult Function(String fileName) verifying,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult? Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult? Function(String errorMessage)? failed,
    TResult? Function(String fileName)? preparingFile,
    TResult? Function(String fileName)? verifying,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult Function(String errorMessage)? failed,
    TResult Function(String fileName)? preparingFile,
    TResult Function(String fileName)? verifying,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferStateIdle value) idle,
    required TResult Function(TransferStateTransferring value) transferring,
    required TResult Function(TransferStateCompleted value) completed,
    required TResult Function(TransferStateFailed value) failed,
    required TResult Function(TransferStatePreparingFile value) preparingFile,
    required TResult Function(TransferStateVerifying value) verifying,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferStateIdle value)? idle,
    TResult? Function(TransferStateTransferring value)? transferring,
    TResult? Function(TransferStateCompleted value)? completed,
    TResult? Function(TransferStateFailed value)? failed,
    TResult? Function(TransferStatePreparingFile value)? preparingFile,
    TResult? Function(TransferStateVerifying value)? verifying,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferStateIdle value)? idle,
    TResult Function(TransferStateTransferring value)? transferring,
    TResult Function(TransferStateCompleted value)? completed,
    TResult Function(TransferStateFailed value)? failed,
    TResult Function(TransferStatePreparingFile value)? preparingFile,
    TResult Function(TransferStateVerifying value)? verifying,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class TransferStateIdle implements TransferState {
  const factory TransferStateIdle() = _$TransferStateIdleImpl;
}

/// @nodoc
abstract class _$$TransferStateTransferringImplCopyWith<$Res> {
  factory _$$TransferStateTransferringImplCopyWith(
          _$TransferStateTransferringImpl value,
          $Res Function(_$TransferStateTransferringImpl) then) =
      __$$TransferStateTransferringImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String fileName,
      int totalBytes,
      int transferredBytes,
      DateTime startTime});
}

/// @nodoc
class __$$TransferStateTransferringImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$TransferStateTransferringImpl>
    implements _$$TransferStateTransferringImplCopyWith<$Res> {
  __$$TransferStateTransferringImplCopyWithImpl(
      _$TransferStateTransferringImpl _value,
      $Res Function(_$TransferStateTransferringImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? totalBytes = null,
    Object? transferredBytes = null,
    Object? startTime = null,
  }) {
    return _then(_$TransferStateTransferringImpl(
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      totalBytes: null == totalBytes
          ? _value.totalBytes
          : totalBytes // ignore: cast_nullable_to_non_nullable
              as int,
      transferredBytes: null == transferredBytes
          ? _value.transferredBytes
          : transferredBytes // ignore: cast_nullable_to_non_nullable
              as int,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class _$TransferStateTransferringImpl implements TransferStateTransferring {
  const _$TransferStateTransferringImpl(
      {required this.fileName,
      required this.totalBytes,
      required this.transferredBytes,
      required this.startTime});

  @override
  final String fileName;
  @override
  final int totalBytes;
  @override
  final int transferredBytes;
  @override
  final DateTime startTime;

  @override
  String toString() {
    return 'TransferState.transferring(fileName: $fileName, totalBytes: $totalBytes, transferredBytes: $transferredBytes, startTime: $startTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferStateTransferringImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.totalBytes, totalBytes) ||
                other.totalBytes == totalBytes) &&
            (identical(other.transferredBytes, transferredBytes) ||
                other.transferredBytes == transferredBytes) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, fileName, totalBytes, transferredBytes, startTime);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferStateTransferringImplCopyWith<_$TransferStateTransferringImpl>
      get copyWith => __$$TransferStateTransferringImplCopyWithImpl<
          _$TransferStateTransferringImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String fileName, int totalBytes,
            int transferredBytes, DateTime startTime)
        transferring,
    required TResult Function(String fileName, int totalBytes,
            Duration duration, String? savedPath)
        completed,
    required TResult Function(String errorMessage) failed,
    required TResult Function(String fileName) preparingFile,
    required TResult Function(String fileName) verifying,
  }) {
    return transferring(fileName, totalBytes, transferredBytes, startTime);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult? Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult? Function(String errorMessage)? failed,
    TResult? Function(String fileName)? preparingFile,
    TResult? Function(String fileName)? verifying,
  }) {
    return transferring?.call(
        fileName, totalBytes, transferredBytes, startTime);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult Function(String errorMessage)? failed,
    TResult Function(String fileName)? preparingFile,
    TResult Function(String fileName)? verifying,
    required TResult orElse(),
  }) {
    if (transferring != null) {
      return transferring(fileName, totalBytes, transferredBytes, startTime);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferStateIdle value) idle,
    required TResult Function(TransferStateTransferring value) transferring,
    required TResult Function(TransferStateCompleted value) completed,
    required TResult Function(TransferStateFailed value) failed,
    required TResult Function(TransferStatePreparingFile value) preparingFile,
    required TResult Function(TransferStateVerifying value) verifying,
  }) {
    return transferring(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferStateIdle value)? idle,
    TResult? Function(TransferStateTransferring value)? transferring,
    TResult? Function(TransferStateCompleted value)? completed,
    TResult? Function(TransferStateFailed value)? failed,
    TResult? Function(TransferStatePreparingFile value)? preparingFile,
    TResult? Function(TransferStateVerifying value)? verifying,
  }) {
    return transferring?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferStateIdle value)? idle,
    TResult Function(TransferStateTransferring value)? transferring,
    TResult Function(TransferStateCompleted value)? completed,
    TResult Function(TransferStateFailed value)? failed,
    TResult Function(TransferStatePreparingFile value)? preparingFile,
    TResult Function(TransferStateVerifying value)? verifying,
    required TResult orElse(),
  }) {
    if (transferring != null) {
      return transferring(this);
    }
    return orElse();
  }
}

abstract class TransferStateTransferring implements TransferState {
  const factory TransferStateTransferring(
      {required final String fileName,
      required final int totalBytes,
      required final int transferredBytes,
      required final DateTime startTime}) = _$TransferStateTransferringImpl;

  String get fileName;
  int get totalBytes;
  int get transferredBytes;
  DateTime get startTime;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferStateTransferringImplCopyWith<_$TransferStateTransferringImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TransferStateCompletedImplCopyWith<$Res> {
  factory _$$TransferStateCompletedImplCopyWith(
          _$TransferStateCompletedImpl value,
          $Res Function(_$TransferStateCompletedImpl) then) =
      __$$TransferStateCompletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String fileName, int totalBytes, Duration duration, String? savedPath});
}

/// @nodoc
class __$$TransferStateCompletedImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$TransferStateCompletedImpl>
    implements _$$TransferStateCompletedImplCopyWith<$Res> {
  __$$TransferStateCompletedImplCopyWithImpl(
      _$TransferStateCompletedImpl _value,
      $Res Function(_$TransferStateCompletedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? totalBytes = null,
    Object? duration = null,
    Object? savedPath = freezed,
  }) {
    return _then(_$TransferStateCompletedImpl(
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      totalBytes: null == totalBytes
          ? _value.totalBytes
          : totalBytes // ignore: cast_nullable_to_non_nullable
              as int,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      savedPath: freezed == savedPath
          ? _value.savedPath
          : savedPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$TransferStateCompletedImpl implements TransferStateCompleted {
  const _$TransferStateCompletedImpl(
      {required this.fileName,
      required this.totalBytes,
      required this.duration,
      this.savedPath});

  @override
  final String fileName;
  @override
  final int totalBytes;
  @override
  final Duration duration;
  @override
  final String? savedPath;

  @override
  String toString() {
    return 'TransferState.completed(fileName: $fileName, totalBytes: $totalBytes, duration: $duration, savedPath: $savedPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferStateCompletedImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.totalBytes, totalBytes) ||
                other.totalBytes == totalBytes) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.savedPath, savedPath) ||
                other.savedPath == savedPath));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, fileName, totalBytes, duration, savedPath);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferStateCompletedImplCopyWith<_$TransferStateCompletedImpl>
      get copyWith => __$$TransferStateCompletedImplCopyWithImpl<
          _$TransferStateCompletedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String fileName, int totalBytes,
            int transferredBytes, DateTime startTime)
        transferring,
    required TResult Function(String fileName, int totalBytes,
            Duration duration, String? savedPath)
        completed,
    required TResult Function(String errorMessage) failed,
    required TResult Function(String fileName) preparingFile,
    required TResult Function(String fileName) verifying,
  }) {
    return completed(fileName, totalBytes, duration, savedPath);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult? Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult? Function(String errorMessage)? failed,
    TResult? Function(String fileName)? preparingFile,
    TResult? Function(String fileName)? verifying,
  }) {
    return completed?.call(fileName, totalBytes, duration, savedPath);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult Function(String errorMessage)? failed,
    TResult Function(String fileName)? preparingFile,
    TResult Function(String fileName)? verifying,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed(fileName, totalBytes, duration, savedPath);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferStateIdle value) idle,
    required TResult Function(TransferStateTransferring value) transferring,
    required TResult Function(TransferStateCompleted value) completed,
    required TResult Function(TransferStateFailed value) failed,
    required TResult Function(TransferStatePreparingFile value) preparingFile,
    required TResult Function(TransferStateVerifying value) verifying,
  }) {
    return completed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferStateIdle value)? idle,
    TResult? Function(TransferStateTransferring value)? transferring,
    TResult? Function(TransferStateCompleted value)? completed,
    TResult? Function(TransferStateFailed value)? failed,
    TResult? Function(TransferStatePreparingFile value)? preparingFile,
    TResult? Function(TransferStateVerifying value)? verifying,
  }) {
    return completed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferStateIdle value)? idle,
    TResult Function(TransferStateTransferring value)? transferring,
    TResult Function(TransferStateCompleted value)? completed,
    TResult Function(TransferStateFailed value)? failed,
    TResult Function(TransferStatePreparingFile value)? preparingFile,
    TResult Function(TransferStateVerifying value)? verifying,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed(this);
    }
    return orElse();
  }
}

abstract class TransferStateCompleted implements TransferState {
  const factory TransferStateCompleted(
      {required final String fileName,
      required final int totalBytes,
      required final Duration duration,
      final String? savedPath}) = _$TransferStateCompletedImpl;

  String get fileName;
  int get totalBytes;
  Duration get duration;
  String? get savedPath;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferStateCompletedImplCopyWith<_$TransferStateCompletedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TransferStateFailedImplCopyWith<$Res> {
  factory _$$TransferStateFailedImplCopyWith(_$TransferStateFailedImpl value,
          $Res Function(_$TransferStateFailedImpl) then) =
      __$$TransferStateFailedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String errorMessage});
}

/// @nodoc
class __$$TransferStateFailedImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$TransferStateFailedImpl>
    implements _$$TransferStateFailedImplCopyWith<$Res> {
  __$$TransferStateFailedImplCopyWithImpl(_$TransferStateFailedImpl _value,
      $Res Function(_$TransferStateFailedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? errorMessage = null,
  }) {
    return _then(_$TransferStateFailedImpl(
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$TransferStateFailedImpl implements TransferStateFailed {
  const _$TransferStateFailedImpl({required this.errorMessage});

  @override
  final String errorMessage;

  @override
  String toString() {
    return 'TransferState.failed(errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferStateFailedImpl &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, errorMessage);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferStateFailedImplCopyWith<_$TransferStateFailedImpl> get copyWith =>
      __$$TransferStateFailedImplCopyWithImpl<_$TransferStateFailedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String fileName, int totalBytes,
            int transferredBytes, DateTime startTime)
        transferring,
    required TResult Function(String fileName, int totalBytes,
            Duration duration, String? savedPath)
        completed,
    required TResult Function(String errorMessage) failed,
    required TResult Function(String fileName) preparingFile,
    required TResult Function(String fileName) verifying,
  }) {
    return failed(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult? Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult? Function(String errorMessage)? failed,
    TResult? Function(String fileName)? preparingFile,
    TResult? Function(String fileName)? verifying,
  }) {
    return failed?.call(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult Function(String errorMessage)? failed,
    TResult Function(String fileName)? preparingFile,
    TResult Function(String fileName)? verifying,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(errorMessage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferStateIdle value) idle,
    required TResult Function(TransferStateTransferring value) transferring,
    required TResult Function(TransferStateCompleted value) completed,
    required TResult Function(TransferStateFailed value) failed,
    required TResult Function(TransferStatePreparingFile value) preparingFile,
    required TResult Function(TransferStateVerifying value) verifying,
  }) {
    return failed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferStateIdle value)? idle,
    TResult? Function(TransferStateTransferring value)? transferring,
    TResult? Function(TransferStateCompleted value)? completed,
    TResult? Function(TransferStateFailed value)? failed,
    TResult? Function(TransferStatePreparingFile value)? preparingFile,
    TResult? Function(TransferStateVerifying value)? verifying,
  }) {
    return failed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferStateIdle value)? idle,
    TResult Function(TransferStateTransferring value)? transferring,
    TResult Function(TransferStateCompleted value)? completed,
    TResult Function(TransferStateFailed value)? failed,
    TResult Function(TransferStatePreparingFile value)? preparingFile,
    TResult Function(TransferStateVerifying value)? verifying,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(this);
    }
    return orElse();
  }
}

abstract class TransferStateFailed implements TransferState {
  const factory TransferStateFailed({required final String errorMessage}) =
      _$TransferStateFailedImpl;

  String get errorMessage;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferStateFailedImplCopyWith<_$TransferStateFailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TransferStatePreparingFileImplCopyWith<$Res> {
  factory _$$TransferStatePreparingFileImplCopyWith(
          _$TransferStatePreparingFileImpl value,
          $Res Function(_$TransferStatePreparingFileImpl) then) =
      __$$TransferStatePreparingFileImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String fileName});
}

/// @nodoc
class __$$TransferStatePreparingFileImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$TransferStatePreparingFileImpl>
    implements _$$TransferStatePreparingFileImplCopyWith<$Res> {
  __$$TransferStatePreparingFileImplCopyWithImpl(
      _$TransferStatePreparingFileImpl _value,
      $Res Function(_$TransferStatePreparingFileImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
  }) {
    return _then(_$TransferStatePreparingFileImpl(
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$TransferStatePreparingFileImpl implements TransferStatePreparingFile {
  const _$TransferStatePreparingFileImpl({required this.fileName});

  @override
  final String fileName;

  @override
  String toString() {
    return 'TransferState.preparingFile(fileName: $fileName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferStatePreparingFileImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, fileName);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferStatePreparingFileImplCopyWith<_$TransferStatePreparingFileImpl>
      get copyWith => __$$TransferStatePreparingFileImplCopyWithImpl<
          _$TransferStatePreparingFileImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String fileName, int totalBytes,
            int transferredBytes, DateTime startTime)
        transferring,
    required TResult Function(String fileName, int totalBytes,
            Duration duration, String? savedPath)
        completed,
    required TResult Function(String errorMessage) failed,
    required TResult Function(String fileName) preparingFile,
    required TResult Function(String fileName) verifying,
  }) {
    return preparingFile(fileName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult? Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult? Function(String errorMessage)? failed,
    TResult? Function(String fileName)? preparingFile,
    TResult? Function(String fileName)? verifying,
  }) {
    return preparingFile?.call(fileName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult Function(String errorMessage)? failed,
    TResult Function(String fileName)? preparingFile,
    TResult Function(String fileName)? verifying,
    required TResult orElse(),
  }) {
    if (preparingFile != null) {
      return preparingFile(fileName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferStateIdle value) idle,
    required TResult Function(TransferStateTransferring value) transferring,
    required TResult Function(TransferStateCompleted value) completed,
    required TResult Function(TransferStateFailed value) failed,
    required TResult Function(TransferStatePreparingFile value) preparingFile,
    required TResult Function(TransferStateVerifying value) verifying,
  }) {
    return preparingFile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferStateIdle value)? idle,
    TResult? Function(TransferStateTransferring value)? transferring,
    TResult? Function(TransferStateCompleted value)? completed,
    TResult? Function(TransferStateFailed value)? failed,
    TResult? Function(TransferStatePreparingFile value)? preparingFile,
    TResult? Function(TransferStateVerifying value)? verifying,
  }) {
    return preparingFile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferStateIdle value)? idle,
    TResult Function(TransferStateTransferring value)? transferring,
    TResult Function(TransferStateCompleted value)? completed,
    TResult Function(TransferStateFailed value)? failed,
    TResult Function(TransferStatePreparingFile value)? preparingFile,
    TResult Function(TransferStateVerifying value)? verifying,
    required TResult orElse(),
  }) {
    if (preparingFile != null) {
      return preparingFile(this);
    }
    return orElse();
  }
}

abstract class TransferStatePreparingFile implements TransferState {
  const factory TransferStatePreparingFile({required final String fileName}) =
      _$TransferStatePreparingFileImpl;

  String get fileName;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferStatePreparingFileImplCopyWith<_$TransferStatePreparingFileImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TransferStateVerifyingImplCopyWith<$Res> {
  factory _$$TransferStateVerifyingImplCopyWith(
          _$TransferStateVerifyingImpl value,
          $Res Function(_$TransferStateVerifyingImpl) then) =
      __$$TransferStateVerifyingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String fileName});
}

/// @nodoc
class __$$TransferStateVerifyingImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$TransferStateVerifyingImpl>
    implements _$$TransferStateVerifyingImplCopyWith<$Res> {
  __$$TransferStateVerifyingImplCopyWithImpl(
      _$TransferStateVerifyingImpl _value,
      $Res Function(_$TransferStateVerifyingImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
  }) {
    return _then(_$TransferStateVerifyingImpl(
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$TransferStateVerifyingImpl implements TransferStateVerifying {
  const _$TransferStateVerifyingImpl({required this.fileName});

  @override
  final String fileName;

  @override
  String toString() {
    return 'TransferState.verifying(fileName: $fileName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferStateVerifyingImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, fileName);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferStateVerifyingImplCopyWith<_$TransferStateVerifyingImpl>
      get copyWith => __$$TransferStateVerifyingImplCopyWithImpl<
          _$TransferStateVerifyingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(String fileName, int totalBytes,
            int transferredBytes, DateTime startTime)
        transferring,
    required TResult Function(String fileName, int totalBytes,
            Duration duration, String? savedPath)
        completed,
    required TResult Function(String errorMessage) failed,
    required TResult Function(String fileName) preparingFile,
    required TResult Function(String fileName) verifying,
  }) {
    return verifying(fileName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult? Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult? Function(String errorMessage)? failed,
    TResult? Function(String fileName)? preparingFile,
    TResult? Function(String fileName)? verifying,
  }) {
    return verifying?.call(fileName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(String fileName, int totalBytes, int transferredBytes,
            DateTime startTime)?
        transferring,
    TResult Function(String fileName, int totalBytes, Duration duration,
            String? savedPath)?
        completed,
    TResult Function(String errorMessage)? failed,
    TResult Function(String fileName)? preparingFile,
    TResult Function(String fileName)? verifying,
    required TResult orElse(),
  }) {
    if (verifying != null) {
      return verifying(fileName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TransferStateIdle value) idle,
    required TResult Function(TransferStateTransferring value) transferring,
    required TResult Function(TransferStateCompleted value) completed,
    required TResult Function(TransferStateFailed value) failed,
    required TResult Function(TransferStatePreparingFile value) preparingFile,
    required TResult Function(TransferStateVerifying value) verifying,
  }) {
    return verifying(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TransferStateIdle value)? idle,
    TResult? Function(TransferStateTransferring value)? transferring,
    TResult? Function(TransferStateCompleted value)? completed,
    TResult? Function(TransferStateFailed value)? failed,
    TResult? Function(TransferStatePreparingFile value)? preparingFile,
    TResult? Function(TransferStateVerifying value)? verifying,
  }) {
    return verifying?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TransferStateIdle value)? idle,
    TResult Function(TransferStateTransferring value)? transferring,
    TResult Function(TransferStateCompleted value)? completed,
    TResult Function(TransferStateFailed value)? failed,
    TResult Function(TransferStatePreparingFile value)? preparingFile,
    TResult Function(TransferStateVerifying value)? verifying,
    required TResult orElse(),
  }) {
    if (verifying != null) {
      return verifying(this);
    }
    return orElse();
  }
}

abstract class TransferStateVerifying implements TransferState {
  const factory TransferStateVerifying({required final String fileName}) =
      _$TransferStateVerifyingImpl;

  String get fileName;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferStateVerifyingImplCopyWith<_$TransferStateVerifyingImpl>
      get copyWith => throw _privateConstructorUsedError;
}
