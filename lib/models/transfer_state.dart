import 'package:freezed_annotation/freezed_annotation.dart';

part 'transfer_state.freezed.dart';

/// State of a file transfer
@freezed
class TransferState with _$TransferState {
  /// No transfer in progress
  const factory TransferState.idle() = TransferStateIdle;

  /// Transfer is in progress
  const factory TransferState.transferring({
    required String fileName,
    required int totalBytes,
    required int transferredBytes,
    required DateTime startTime,
  }) = TransferStateTransferring;

  /// Transfer completed successfully
  const factory TransferState.completed({
    required String fileName,
    required int totalBytes,
    required Duration duration,
    String? savedPath, // Path where file was saved (optional)
  }) = TransferStateCompleted;

  /// Transfer failed with error
  const factory TransferState.failed({
    required String errorMessage,
  }) = TransferStateFailed;

  /// Calculating file hash
  const factory TransferState.preparingFile({
    required String fileName,
  }) = TransferStatePreparingFile;

  /// Verifying received file integrity
  const factory TransferState.verifying({
    required String fileName,
  }) = TransferStateVerifying;
}

/// Extension to calculate progress percentage
extension TransferStateExtension on TransferState {
  /// Get progress as a value between 0.0 and 1.0
  double get progress {
    return when(
      idle: () => 0.0,
      transferring: (_, total, transferred, __) {
        if (total == 0) return 0.0;
        return (transferred / total).clamp(0.0, 1.0);
      },
      completed: (_, __, ___, ____) => 1.0,
      failed: (_) => 0.0,
      preparingFile: (_) => 0.0,
      verifying: (_) => 0.95, // Almost done
    );
  }

  /// Get human-readable status text
  String get statusText {
    return when(
      idle: () => 'Ready',
      transferring: (fileName, _, __, ___) => 'Transferring $fileName...',
      completed: (fileName, _, __, ___) => 'Transfer complete: $fileName',
      failed: (error) => 'Failed: $error',
      preparingFile: (fileName) => 'Preparing $fileName...',
      verifying: (fileName) => 'Verifying $fileName...',
    );
  }

  /// Calculate transfer speed in bytes per second
  int? get bytesPerSecond {
    return maybeWhen(
      transferring: (_, __, transferred, startTime) {
        final elapsed = DateTime.now().difference(startTime);
        if (elapsed.inSeconds == 0) return null;
        return transferred ~/ elapsed.inSeconds;
      },
      orElse: () => null,
    );
  }
}
