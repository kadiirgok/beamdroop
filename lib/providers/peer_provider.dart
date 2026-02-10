import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/connection_state.dart';
import '../services/peer_service.dart';
import '../services/file_transfer_service.dart';
import 'transfer_history_provider.dart';

part 'peer_provider.g.dart';

/// Provider for PeerService instance
@riverpod
PeerService peerService(PeerServiceRef ref) {
  final service = PeerService();

  // Dispose when provider is disposed
  ref.onDispose(() {
    service.dispose();
  });

  return service;
}

/// Provider for FileTransferService instance (EAGER - initialized on app start)
@Riverpod(keepAlive: true)
Future<FileTransferService> fileTransferService(FileTransferServiceRef ref) async {
  print('🔧 Initializing FileTransferService...');

  final peerService = ref.watch(peerServiceProvider);
  final historyService = await ref.watch(transferHistoryServiceProvider.future);

  final service = FileTransferService(
    peerService,
    historyService: historyService,
  );

  print('✅ FileTransferService initialized and listening to dataStream!');

  ref.onDispose(() {
    print('🔴 FileTransferService disposed');
    service.dispose();
  });

  return service;
}

/// Provider for connection state
@riverpod
class PeerConnection extends _$PeerConnection {
  @override
  ConnectionState build() {
    final peerService = ref.watch(peerServiceProvider);

    // Initialize peer on first build
    _initializePeer();

    // Listen to peer ID updates
    peerService.peerIdStream.listen((peerId) {
      final code = peerService.sixDigitCode;
      if (code != null) {
        state = ConnectionState.connected(
          remotePeerId: '',
          myPeerId: peerId,
          sixDigitCode: code,
        );
      }
    });

    // Listen to connection updates
    peerService.connectionStream.listen((connection) {
      state = ConnectionState.connected(
        remotePeerId: connection.peer,
        myPeerId: peerService.myPeerId ?? '',
        sixDigitCode: peerService.sixDigitCode ?? '',
      );
    });

    // Listen to errors
    peerService.errorStream.listen((error) {
      state = ConnectionState.error(message: error);
    });

    return const ConnectionState.initializing();
  }

  Future<void> _initializePeer() async {
    try {
      final peerService = ref.read(peerServiceProvider);
      await peerService.initialize();
    } catch (e) {
      state = ConnectionState.error(message: e.toString());
    }
  }

  Future<void> connectToPeer(String sixDigitCode) async {
    try {
      state = ConnectionState.connecting(targetPeerId: sixDigitCode);
      final peerService = ref.read(peerServiceProvider);
      await peerService.connectToPeer(sixDigitCode);
    } catch (e) {
      state = ConnectionState.error(message: e.toString());
    }
  }

  void disconnect() {
    final peerService = ref.read(peerServiceProvider);
    peerService.disconnect();
    state = const ConnectionState.disconnected();
  }
}

/// Provider to get my six-digit connection code
@riverpod
String? myConnectionCode(MyConnectionCodeRef ref) {
  final connectionState = ref.watch(peerConnectionProvider);
  return connectionState.connectionCode;
}

/// Provider to check if connected
@riverpod
bool isConnected(IsConnectedRef ref) {
  final connectionState = ref.watch(peerConnectionProvider);
  return connectionState.isConnected;
}

/// Provider for peer connection status messages
final peerStatusStreamProvider = StreamProvider<String>((ref) {
  final peerService = ref.watch(peerServiceProvider);
  return peerService.statusStream;
});

/// Provider for file transfer status messages
final transferStatusStreamProvider = StreamProvider<String>((ref) async* {
  // Wait for the async fileTransferService to load
  final fileTransferServiceAsync = ref.watch(fileTransferServiceProvider);

  await for (final asyncValue in Stream.value(fileTransferServiceAsync)) {
    if (asyncValue.hasValue) {
      final service = asyncValue.value!;
      await for (final status in service.statusStream) {
        yield status;
      }
    }
  }
});
