// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_metadata.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FileMetadata _$FileMetadataFromJson(Map<String, dynamic> json) {
  return _FileMetadata.fromJson(json);
}

/// @nodoc
mixin _$FileMetadata {
  String get fileName => throw _privateConstructorUsedError;
  int get fileSize => throw _privateConstructorUsedError;
  String get fileType => throw _privateConstructorUsedError;
  String get transferId => throw _privateConstructorUsedError;
  String get fileHash => throw _privateConstructorUsedError;
  int get totalChunks => throw _privateConstructorUsedError;

  /// Serializes this FileMetadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FileMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FileMetadataCopyWith<FileMetadata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FileMetadataCopyWith<$Res> {
  factory $FileMetadataCopyWith(
          FileMetadata value, $Res Function(FileMetadata) then) =
      _$FileMetadataCopyWithImpl<$Res, FileMetadata>;
  @useResult
  $Res call(
      {String fileName,
      int fileSize,
      String fileType,
      String transferId,
      String fileHash,
      int totalChunks});
}

/// @nodoc
class _$FileMetadataCopyWithImpl<$Res, $Val extends FileMetadata>
    implements $FileMetadataCopyWith<$Res> {
  _$FileMetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FileMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? fileSize = null,
    Object? fileType = null,
    Object? transferId = null,
    Object? fileHash = null,
    Object? totalChunks = null,
  }) {
    return _then(_value.copyWith(
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: null == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      fileType: null == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String,
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      fileHash: null == fileHash
          ? _value.fileHash
          : fileHash // ignore: cast_nullable_to_non_nullable
              as String,
      totalChunks: null == totalChunks
          ? _value.totalChunks
          : totalChunks // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FileMetadataImplCopyWith<$Res>
    implements $FileMetadataCopyWith<$Res> {
  factory _$$FileMetadataImplCopyWith(
          _$FileMetadataImpl value, $Res Function(_$FileMetadataImpl) then) =
      __$$FileMetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String fileName,
      int fileSize,
      String fileType,
      String transferId,
      String fileHash,
      int totalChunks});
}

/// @nodoc
class __$$FileMetadataImplCopyWithImpl<$Res>
    extends _$FileMetadataCopyWithImpl<$Res, _$FileMetadataImpl>
    implements _$$FileMetadataImplCopyWith<$Res> {
  __$$FileMetadataImplCopyWithImpl(
      _$FileMetadataImpl _value, $Res Function(_$FileMetadataImpl) _then)
      : super(_value, _then);

  /// Create a copy of FileMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? fileSize = null,
    Object? fileType = null,
    Object? transferId = null,
    Object? fileHash = null,
    Object? totalChunks = null,
  }) {
    return _then(_$FileMetadataImpl(
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: null == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      fileType: null == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String,
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      fileHash: null == fileHash
          ? _value.fileHash
          : fileHash // ignore: cast_nullable_to_non_nullable
              as String,
      totalChunks: null == totalChunks
          ? _value.totalChunks
          : totalChunks // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FileMetadataImpl implements _FileMetadata {
  const _$FileMetadataImpl(
      {required this.fileName,
      required this.fileSize,
      required this.fileType,
      required this.transferId,
      required this.fileHash,
      required this.totalChunks});

  factory _$FileMetadataImpl.fromJson(Map<String, dynamic> json) =>
      _$$FileMetadataImplFromJson(json);

  @override
  final String fileName;
  @override
  final int fileSize;
  @override
  final String fileType;
  @override
  final String transferId;
  @override
  final String fileHash;
  @override
  final int totalChunks;

  @override
  String toString() {
    return 'FileMetadata(fileName: $fileName, fileSize: $fileSize, fileType: $fileType, transferId: $transferId, fileHash: $fileHash, totalChunks: $totalChunks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FileMetadataImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.fileType, fileType) ||
                other.fileType == fileType) &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId) &&
            (identical(other.fileHash, fileHash) ||
                other.fileHash == fileHash) &&
            (identical(other.totalChunks, totalChunks) ||
                other.totalChunks == totalChunks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, fileName, fileSize, fileType,
      transferId, fileHash, totalChunks);

  /// Create a copy of FileMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FileMetadataImplCopyWith<_$FileMetadataImpl> get copyWith =>
      __$$FileMetadataImplCopyWithImpl<_$FileMetadataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FileMetadataImplToJson(
      this,
    );
  }
}

abstract class _FileMetadata implements FileMetadata {
  const factory _FileMetadata(
      {required final String fileName,
      required final int fileSize,
      required final String fileType,
      required final String transferId,
      required final String fileHash,
      required final int totalChunks}) = _$FileMetadataImpl;

  factory _FileMetadata.fromJson(Map<String, dynamic> json) =
      _$FileMetadataImpl.fromJson;

  @override
  String get fileName;
  @override
  int get fileSize;
  @override
  String get fileType;
  @override
  String get transferId;
  @override
  String get fileHash;
  @override
  int get totalChunks;

  /// Create a copy of FileMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FileMetadataImplCopyWith<_$FileMetadataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FileHeaderMessage _$FileHeaderMessageFromJson(Map<String, dynamic> json) {
  return _FileHeaderMessage.fromJson(json);
}

/// @nodoc
mixin _$FileHeaderMessage {
  MessageType get type => throw _privateConstructorUsedError;
  FileMetadata get metadata => throw _privateConstructorUsedError;

  /// Serializes this FileHeaderMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FileHeaderMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FileHeaderMessageCopyWith<FileHeaderMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FileHeaderMessageCopyWith<$Res> {
  factory $FileHeaderMessageCopyWith(
          FileHeaderMessage value, $Res Function(FileHeaderMessage) then) =
      _$FileHeaderMessageCopyWithImpl<$Res, FileHeaderMessage>;
  @useResult
  $Res call({MessageType type, FileMetadata metadata});

  $FileMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class _$FileHeaderMessageCopyWithImpl<$Res, $Val extends FileHeaderMessage>
    implements $FileHeaderMessageCopyWith<$Res> {
  _$FileHeaderMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FileHeaderMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? metadata = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MessageType,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as FileMetadata,
    ) as $Val);
  }

  /// Create a copy of FileHeaderMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FileMetadataCopyWith<$Res> get metadata {
    return $FileMetadataCopyWith<$Res>(_value.metadata, (value) {
      return _then(_value.copyWith(metadata: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FileHeaderMessageImplCopyWith<$Res>
    implements $FileHeaderMessageCopyWith<$Res> {
  factory _$$FileHeaderMessageImplCopyWith(_$FileHeaderMessageImpl value,
          $Res Function(_$FileHeaderMessageImpl) then) =
      __$$FileHeaderMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({MessageType type, FileMetadata metadata});

  @override
  $FileMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class __$$FileHeaderMessageImplCopyWithImpl<$Res>
    extends _$FileHeaderMessageCopyWithImpl<$Res, _$FileHeaderMessageImpl>
    implements _$$FileHeaderMessageImplCopyWith<$Res> {
  __$$FileHeaderMessageImplCopyWithImpl(_$FileHeaderMessageImpl _value,
      $Res Function(_$FileHeaderMessageImpl) _then)
      : super(_value, _then);

  /// Create a copy of FileHeaderMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? metadata = null,
  }) {
    return _then(_$FileHeaderMessageImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MessageType,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as FileMetadata,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FileHeaderMessageImpl implements _FileHeaderMessage {
  const _$FileHeaderMessageImpl({required this.type, required this.metadata});

  factory _$FileHeaderMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$FileHeaderMessageImplFromJson(json);

  @override
  final MessageType type;
  @override
  final FileMetadata metadata;

  @override
  String toString() {
    return 'FileHeaderMessage(type: $type, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FileHeaderMessageImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, metadata);

  /// Create a copy of FileHeaderMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FileHeaderMessageImplCopyWith<_$FileHeaderMessageImpl> get copyWith =>
      __$$FileHeaderMessageImplCopyWithImpl<_$FileHeaderMessageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FileHeaderMessageImplToJson(
      this,
    );
  }
}

abstract class _FileHeaderMessage implements FileHeaderMessage {
  const factory _FileHeaderMessage(
      {required final MessageType type,
      required final FileMetadata metadata}) = _$FileHeaderMessageImpl;

  factory _FileHeaderMessage.fromJson(Map<String, dynamic> json) =
      _$FileHeaderMessageImpl.fromJson;

  @override
  MessageType get type;
  @override
  FileMetadata get metadata;

  /// Create a copy of FileHeaderMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FileHeaderMessageImplCopyWith<_$FileHeaderMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FileChunkMessage _$FileChunkMessageFromJson(Map<String, dynamic> json) {
  return _FileChunkMessage.fromJson(json);
}

/// @nodoc
mixin _$FileChunkMessage {
  MessageType get type => throw _privateConstructorUsedError;
  String get transferId => throw _privateConstructorUsedError;
  int get chunkIndex => throw _privateConstructorUsedError;
  int get totalChunks => throw _privateConstructorUsedError;
  String get data => throw _privateConstructorUsedError;

  /// Serializes this FileChunkMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FileChunkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FileChunkMessageCopyWith<FileChunkMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FileChunkMessageCopyWith<$Res> {
  factory $FileChunkMessageCopyWith(
          FileChunkMessage value, $Res Function(FileChunkMessage) then) =
      _$FileChunkMessageCopyWithImpl<$Res, FileChunkMessage>;
  @useResult
  $Res call(
      {MessageType type,
      String transferId,
      int chunkIndex,
      int totalChunks,
      String data});
}

/// @nodoc
class _$FileChunkMessageCopyWithImpl<$Res, $Val extends FileChunkMessage>
    implements $FileChunkMessageCopyWith<$Res> {
  _$FileChunkMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FileChunkMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? transferId = null,
    Object? chunkIndex = null,
    Object? totalChunks = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MessageType,
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      chunkIndex: null == chunkIndex
          ? _value.chunkIndex
          : chunkIndex // ignore: cast_nullable_to_non_nullable
              as int,
      totalChunks: null == totalChunks
          ? _value.totalChunks
          : totalChunks // ignore: cast_nullable_to_non_nullable
              as int,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FileChunkMessageImplCopyWith<$Res>
    implements $FileChunkMessageCopyWith<$Res> {
  factory _$$FileChunkMessageImplCopyWith(_$FileChunkMessageImpl value,
          $Res Function(_$FileChunkMessageImpl) then) =
      __$$FileChunkMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {MessageType type,
      String transferId,
      int chunkIndex,
      int totalChunks,
      String data});
}

/// @nodoc
class __$$FileChunkMessageImplCopyWithImpl<$Res>
    extends _$FileChunkMessageCopyWithImpl<$Res, _$FileChunkMessageImpl>
    implements _$$FileChunkMessageImplCopyWith<$Res> {
  __$$FileChunkMessageImplCopyWithImpl(_$FileChunkMessageImpl _value,
      $Res Function(_$FileChunkMessageImpl) _then)
      : super(_value, _then);

  /// Create a copy of FileChunkMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? transferId = null,
    Object? chunkIndex = null,
    Object? totalChunks = null,
    Object? data = null,
  }) {
    return _then(_$FileChunkMessageImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MessageType,
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      chunkIndex: null == chunkIndex
          ? _value.chunkIndex
          : chunkIndex // ignore: cast_nullable_to_non_nullable
              as int,
      totalChunks: null == totalChunks
          ? _value.totalChunks
          : totalChunks // ignore: cast_nullable_to_non_nullable
              as int,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FileChunkMessageImpl implements _FileChunkMessage {
  const _$FileChunkMessageImpl(
      {required this.type,
      required this.transferId,
      required this.chunkIndex,
      required this.totalChunks,
      required this.data});

  factory _$FileChunkMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$FileChunkMessageImplFromJson(json);

  @override
  final MessageType type;
  @override
  final String transferId;
  @override
  final int chunkIndex;
  @override
  final int totalChunks;
  @override
  final String data;

  @override
  String toString() {
    return 'FileChunkMessage(type: $type, transferId: $transferId, chunkIndex: $chunkIndex, totalChunks: $totalChunks, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FileChunkMessageImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId) &&
            (identical(other.chunkIndex, chunkIndex) ||
                other.chunkIndex == chunkIndex) &&
            (identical(other.totalChunks, totalChunks) ||
                other.totalChunks == totalChunks) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, type, transferId, chunkIndex, totalChunks, data);

  /// Create a copy of FileChunkMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FileChunkMessageImplCopyWith<_$FileChunkMessageImpl> get copyWith =>
      __$$FileChunkMessageImplCopyWithImpl<_$FileChunkMessageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FileChunkMessageImplToJson(
      this,
    );
  }
}

abstract class _FileChunkMessage implements FileChunkMessage {
  const factory _FileChunkMessage(
      {required final MessageType type,
      required final String transferId,
      required final int chunkIndex,
      required final int totalChunks,
      required final String data}) = _$FileChunkMessageImpl;

  factory _FileChunkMessage.fromJson(Map<String, dynamic> json) =
      _$FileChunkMessageImpl.fromJson;

  @override
  MessageType get type;
  @override
  String get transferId;
  @override
  int get chunkIndex;
  @override
  int get totalChunks;
  @override
  String get data;

  /// Create a copy of FileChunkMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FileChunkMessageImplCopyWith<_$FileChunkMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransferCompleteMessage _$TransferCompleteMessageFromJson(
    Map<String, dynamic> json) {
  return _TransferCompleteMessage.fromJson(json);
}

/// @nodoc
mixin _$TransferCompleteMessage {
  MessageType get type => throw _privateConstructorUsedError;
  String get transferId => throw _privateConstructorUsedError;
  bool get success => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Serializes this TransferCompleteMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferCompleteMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferCompleteMessageCopyWith<TransferCompleteMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferCompleteMessageCopyWith<$Res> {
  factory $TransferCompleteMessageCopyWith(TransferCompleteMessage value,
          $Res Function(TransferCompleteMessage) then) =
      _$TransferCompleteMessageCopyWithImpl<$Res, TransferCompleteMessage>;
  @useResult
  $Res call(
      {MessageType type,
      String transferId,
      bool success,
      String? errorMessage});
}

/// @nodoc
class _$TransferCompleteMessageCopyWithImpl<$Res,
        $Val extends TransferCompleteMessage>
    implements $TransferCompleteMessageCopyWith<$Res> {
  _$TransferCompleteMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferCompleteMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? transferId = null,
    Object? success = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MessageType,
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransferCompleteMessageImplCopyWith<$Res>
    implements $TransferCompleteMessageCopyWith<$Res> {
  factory _$$TransferCompleteMessageImplCopyWith(
          _$TransferCompleteMessageImpl value,
          $Res Function(_$TransferCompleteMessageImpl) then) =
      __$$TransferCompleteMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {MessageType type,
      String transferId,
      bool success,
      String? errorMessage});
}

/// @nodoc
class __$$TransferCompleteMessageImplCopyWithImpl<$Res>
    extends _$TransferCompleteMessageCopyWithImpl<$Res,
        _$TransferCompleteMessageImpl>
    implements _$$TransferCompleteMessageImplCopyWith<$Res> {
  __$$TransferCompleteMessageImplCopyWithImpl(
      _$TransferCompleteMessageImpl _value,
      $Res Function(_$TransferCompleteMessageImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferCompleteMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? transferId = null,
    Object? success = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_$TransferCompleteMessageImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MessageType,
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferCompleteMessageImpl implements _TransferCompleteMessage {
  const _$TransferCompleteMessageImpl(
      {required this.type,
      required this.transferId,
      required this.success,
      this.errorMessage});

  factory _$TransferCompleteMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferCompleteMessageImplFromJson(json);

  @override
  final MessageType type;
  @override
  final String transferId;
  @override
  final bool success;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'TransferCompleteMessage(type: $type, transferId: $transferId, success: $success, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferCompleteMessageImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId) &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, type, transferId, success, errorMessage);

  /// Create a copy of TransferCompleteMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferCompleteMessageImplCopyWith<_$TransferCompleteMessageImpl>
      get copyWith => __$$TransferCompleteMessageImplCopyWithImpl<
          _$TransferCompleteMessageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferCompleteMessageImplToJson(
      this,
    );
  }
}

abstract class _TransferCompleteMessage implements TransferCompleteMessage {
  const factory _TransferCompleteMessage(
      {required final MessageType type,
      required final String transferId,
      required final bool success,
      final String? errorMessage}) = _$TransferCompleteMessageImpl;

  factory _TransferCompleteMessage.fromJson(Map<String, dynamic> json) =
      _$TransferCompleteMessageImpl.fromJson;

  @override
  MessageType get type;
  @override
  String get transferId;
  @override
  bool get success;
  @override
  String? get errorMessage;

  /// Create a copy of TransferCompleteMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferCompleteMessageImplCopyWith<_$TransferCompleteMessageImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ProtocolMessage _$ProtocolMessageFromJson(Map<String, dynamic> json) {
  return _ProtocolMessage.fromJson(json);
}

/// @nodoc
mixin _$ProtocolMessage {
  MessageType get type => throw _privateConstructorUsedError;
  Map<String, dynamic> get payload => throw _privateConstructorUsedError;

  /// Serializes this ProtocolMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProtocolMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProtocolMessageCopyWith<ProtocolMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProtocolMessageCopyWith<$Res> {
  factory $ProtocolMessageCopyWith(
          ProtocolMessage value, $Res Function(ProtocolMessage) then) =
      _$ProtocolMessageCopyWithImpl<$Res, ProtocolMessage>;
  @useResult
  $Res call({MessageType type, Map<String, dynamic> payload});
}

/// @nodoc
class _$ProtocolMessageCopyWithImpl<$Res, $Val extends ProtocolMessage>
    implements $ProtocolMessageCopyWith<$Res> {
  _$ProtocolMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProtocolMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? payload = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MessageType,
      payload: null == payload
          ? _value.payload
          : payload // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProtocolMessageImplCopyWith<$Res>
    implements $ProtocolMessageCopyWith<$Res> {
  factory _$$ProtocolMessageImplCopyWith(_$ProtocolMessageImpl value,
          $Res Function(_$ProtocolMessageImpl) then) =
      __$$ProtocolMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({MessageType type, Map<String, dynamic> payload});
}

/// @nodoc
class __$$ProtocolMessageImplCopyWithImpl<$Res>
    extends _$ProtocolMessageCopyWithImpl<$Res, _$ProtocolMessageImpl>
    implements _$$ProtocolMessageImplCopyWith<$Res> {
  __$$ProtocolMessageImplCopyWithImpl(
      _$ProtocolMessageImpl _value, $Res Function(_$ProtocolMessageImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProtocolMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? payload = null,
  }) {
    return _then(_$ProtocolMessageImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MessageType,
      payload: null == payload
          ? _value._payload
          : payload // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProtocolMessageImpl implements _ProtocolMessage {
  const _$ProtocolMessageImpl(
      {required this.type, required final Map<String, dynamic> payload})
      : _payload = payload;

  factory _$ProtocolMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProtocolMessageImplFromJson(json);

  @override
  final MessageType type;
  final Map<String, dynamic> _payload;
  @override
  Map<String, dynamic> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }

  @override
  String toString() {
    return 'ProtocolMessage(type: $type, payload: $payload)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProtocolMessageImpl &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._payload, _payload));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, type, const DeepCollectionEquality().hash(_payload));

  /// Create a copy of ProtocolMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProtocolMessageImplCopyWith<_$ProtocolMessageImpl> get copyWith =>
      __$$ProtocolMessageImplCopyWithImpl<_$ProtocolMessageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProtocolMessageImplToJson(
      this,
    );
  }
}

abstract class _ProtocolMessage implements ProtocolMessage {
  const factory _ProtocolMessage(
      {required final MessageType type,
      required final Map<String, dynamic> payload}) = _$ProtocolMessageImpl;

  factory _ProtocolMessage.fromJson(Map<String, dynamic> json) =
      _$ProtocolMessageImpl.fromJson;

  @override
  MessageType get type;
  @override
  Map<String, dynamic> get payload;

  /// Create a copy of ProtocolMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProtocolMessageImplCopyWith<_$ProtocolMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
