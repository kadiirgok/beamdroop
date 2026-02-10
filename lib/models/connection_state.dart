import 'package:freezed_annotation/freezed_annotation.dart';

part 'connection_state.freezed.dart';

/// State of peer connection
@freezed
class ConnectionState with _$ConnectionState {
  /// Not connected to any peer
  const factory ConnectionState.disconnected() = ConnectionStateDisconnected;

  /// Attempting to connect to a peer
  const factory ConnectionState.connecting({
    required String targetPeerId,
  }) = ConnectionStateConnecting;

  /// Connected to a peer
  const factory ConnectionState.connected({
    required String remotePeerId,
    required String myPeerId,
    required String sixDigitCode,
  }) = ConnectionStateConnected;

  /// Connection error occurred
  const factory ConnectionState.error({
    required String message,
  }) = ConnectionStateError;

  /// Peer initialization in progress
  const factory ConnectionState.initializing() = ConnectionStateInitializing;
}

/// Extension for connection state helpers
extension ConnectionStateExtension on ConnectionState {
  /// Check if currently connected
  bool get isConnected {
    return maybeWhen(
      connected: (_, __, ___) => true,
      orElse: () => false,
    );
  }

  /// Get connection status text
  String get statusText {
    return when(
      disconnected: () => 'Disconnected',
      connecting: (peerId) => 'Connecting to $peerId...',
      connected: (remotePeerId, _, __) => 'Connected to $remotePeerId',
      error: (message) => 'Error: $message',
      initializing: () => 'Initializing...',
    );
  }

  /// Get the six-digit code if connected
  String? get connectionCode {
    return maybeWhen(
      connected: (_, __, code) => code,
      orElse: () => null,
    );
  }
}
