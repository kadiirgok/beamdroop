import 'package:freezed_annotation/freezed_annotation.dart';
import '../utils/message_types.dart';

part 'file_metadata.freezed.dart';
part 'file_metadata.g.dart';

/// File metadata sent in the header message
@freezed
class FileMetadata with _$FileMetadata {
  const factory FileMetadata({
    required String fileName,
    required int fileSize,
    required String fileType,
    required String transferId,
    required String fileHash,
    required int totalChunks,
  }) = _FileMetadata;

  factory FileMetadata.fromJson(Map<String, dynamic> json) =>
      _$FileMetadataFromJson(json);
}

/// File header message (first message sent)
@freezed
class FileHeaderMessage with _$FileHeaderMessage {
  const factory FileHeaderMessage({
    required MessageType type,
    required FileMetadata metadata,
  }) = _FileHeaderMessage;

  factory FileHeaderMessage.fromJson(Map<String, dynamic> json) =>
      _$FileHeaderMessageFromJson(json);
}

/// File chunk message (data transfer)
@freezed
class FileChunkMessage with _$FileChunkMessage {
  const factory FileChunkMessage({
    required MessageType type,
    required String transferId,
    required int chunkIndex,
    required int totalChunks,
    required String data, // Base64 encoded binary data
  }) = _FileChunkMessage;

  factory FileChunkMessage.fromJson(Map<String, dynamic> json) =>
      _$FileChunkMessageFromJson(json);
}

/// Transfer complete message
@freezed
class TransferCompleteMessage with _$TransferCompleteMessage {
  const factory TransferCompleteMessage({
    required MessageType type,
    required String transferId,
    required bool success,
    String? errorMessage,
  }) = _TransferCompleteMessage;

  factory TransferCompleteMessage.fromJson(Map<String, dynamic> json) =>
      _$TransferCompleteMessageFromJson(json);
}

/// Generic protocol message wrapper
@freezed
class ProtocolMessage with _$ProtocolMessage {
  const factory ProtocolMessage({
    required MessageType type,
    required Map<String, dynamic> payload,
  }) = _ProtocolMessage;

  factory ProtocolMessage.fromJson(Map<String, dynamic> json) =>
      _$ProtocolMessageFromJson(json);
}
