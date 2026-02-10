// Protocol message types for P2P file transfer

/// Enum for different types of messages exchanged during file transfer
enum MessageType {
  /// Initial file metadata (name, size, hash, total chunks)
  fileHeader,

  /// A chunk of file data
  fileChunk,

  /// Acknowledgment for received chunk (optional, for reliability)
  chunkAck,

  /// Transfer completed successfully
  transferComplete,

  /// Transfer failed with error
  transferError,

  /// Hash verification request/response
  hashVerification,
}

/// Extension to convert MessageType to string and vice versa
extension MessageTypeExtension on MessageType {
  String toJson() => toString().split('.').last;

  static MessageType fromJson(String value) {
    return MessageType.values.firstWhere(
      (e) => e.toString().split('.').last == value,
      orElse: () => MessageType.transferError,
    );
  }
}
