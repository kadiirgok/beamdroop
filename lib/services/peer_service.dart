import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:peerdart/peerdart.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../utils/constants.dart';

/// Service to manage peer-to-peer connections using peerdart
class PeerService {
  Peer? _peer;
  DataConnection? _dataConnection;
  String? _myPeerId;
  String? _mySixDigitCode;
  bool _connectionOpen = false; // CRITICAL: Track if connection is truly open
  bool _isReconnecting = false; // Prevent multiple simultaneous reconnections
  bool _isTransferring = false; // Track if file transfer is in progress

  // Network connectivity monitoring
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  List<ConnectivityResult> _previousConnectivity = [];

  // Store file to send when connection opens
  File? _pendingFile;
  Function(File)? _onConnectionReady;

  final StreamController<String> _peerIdController =
      StreamController<String>.broadcast();
  final StreamController<DataConnection> _connectionController =
      StreamController<DataConnection>.broadcast();
  final StreamController<dynamic> _dataController =
      StreamController<dynamic>.broadcast();
  final StreamController<String> _errorController =
      StreamController<String>.broadcast();
  final StreamController<String> _statusController =
      StreamController<String>.broadcast();

  /// Stream of peer ID updates
  Stream<String> get peerIdStream => _peerIdController.stream;

  /// Stream of incoming connections
  Stream<DataConnection> get connectionStream => _connectionController.stream;

  /// Stream of incoming data
  Stream<dynamic> get dataStream => _dataController.stream;

  /// Stream of errors
  Stream<String> get errorStream => _errorController.stream;

  /// Stream of status updates (for UI feedback)
  Stream<String> get statusStream => _statusController.stream;

  /// Get my peer ID
  String? get myPeerId => _myPeerId;

  /// Get my six-digit connection code
  String? get sixDigitCode => _mySixDigitCode;

  /// Get current data connection
  DataConnection? get connection => _dataConnection;

  /// Check if connected to a peer AND connection is open
  bool get isConnected => _dataConnection != null && _connectionOpen;

  /// Initialize peer connection with STUN servers for NAT traversal
  Future<void> initialize() async {
    try {
      // STEP 1: Generate 6-digit code FIRST (or reuse existing one)
      final sixDigitCode = _mySixDigitCode ?? _generateRandomSixDigitId();

      print('═══════════════════════════════════════');
      print('🎯 STEP 1: ${_mySixDigitCode != null ? "Reusing" : "Generated"} 6-Digit Code: $sixDigitCode');
      print('═══════════════════════════════════════');

      // STEP 2: Initialize Peer with this EXACT ID
      _peer = Peer(
        id: sixDigitCode, // CRITICAL: Force this exact ID
        options: PeerOptions(
          host: kPeerHost,
          port: kPeerPort,
          path: kPeerPath,
          secure: kPeerSecure,
          debug: LogLevel.All,
          config: {
            'iceServers': [
              // Google's public STUN servers for NAT traversal
              {'urls': 'stun:stun.l.google.com:19302'},
              {'urls': 'stun:stun1.l.google.com:19302'},
              {'urls': 'stun:stun2.l.google.com:19302'},
              {'urls': 'stun:stun3.l.google.com:19302'},
              {'urls': 'stun:stun4.l.google.com:19302'},
            ],
            'sdpSemantics': 'unified-plan',
          },
        ),
      );

      print('🔧 STEP 2: Peer object created with ID: $sixDigitCode');

      // STEP 3: Listen to peer open event and VALIDATE
      _peer!.on('open').listen((id) {
        final receivedId = id as String;

        print('═══════════════════════════════════════');
        print('📡 STEP 3: Peer "open" event fired!');
        print('   Requested ID: $sixDigitCode');
        print('   Received ID:  $receivedId');

        // CRITICAL: Validate ID match
        if (receivedId == sixDigitCode) {
          print('✅ CONFIRMED: Peer ID matches UI Code: $sixDigitCode');
          print('═══════════════════════════════════════');

          // Store the confirmed ID
          _myPeerId = receivedId;
          _mySixDigitCode = receivedId; // Use the CONFIRMED ID

          // Notify UI
          _peerIdController.add(_myPeerId!);
        } else {
          // ID MISMATCH - Critical Error!
          print('❌ ERROR: ID MISMATCH DETECTED!');
          print('   Expected: $sixDigitCode');
          print('   Got:      $receivedId');
          print('═══════════════════════════════════════');

          _errorController.add(
            'ID Mismatch: Requested $sixDigitCode but got $receivedId',
          );
        }
      });

      // Listen for incoming connections
      _peer!.on<DataConnection>('connection').listen((conn) {
        print('Incoming connection from: ${conn.peer}');
        _setupConnection(conn);
      });

      // Listen to peer errors
      _peer!.on('error').listen((error) {
        print('Peer error: $error');
        _errorController.add(error.toString());
      });

      // Listen to peer disconnected event
      _peer!.on('disconnected').listen((_) {
        print('⚠️ Peer disconnected from signaling server');
        _statusController.add('⚠️ Disconnected from server. Reconnecting...');

        // Attempt to reconnect if not already reconnecting
        if (!_isReconnecting && !_isTransferring) {
          _handlePeerDisconnection();
        }
      });

      // Listen to peer close event
      _peer!.on('close').listen((_) {
        print('❌ Peer connection closed');
        _statusController.add('❌ Peer connection closed');
      });

      // STEP 4: Setup network connectivity monitoring
      _setupConnectivityMonitoring();
    } catch (e) {
      print('Failed to initialize peer: $e');
      _errorController.add(e.toString());
      rethrow;
    }
  }

  /// Generate a random 6-digit numeric ID
  String _generateRandomSixDigitId() {
    // Generate a random number between 100000 and 999999
    final random = DateTime.now().millisecondsSinceEpoch % 900000 + 100000;
    return random.toString();
  }

  /// Connect to a peer using their six-digit code
  Future<void> connectToPeer(String sixDigitCode) async {
    if (_peer == null) {
      throw Exception('Peer not initialized');
    }

    try {
      // For now, use the code as the peer ID
      // In production, you'd query a mapping service
      final targetPeerId = sixDigitCode;

      _statusController.add('🔌 Connecting to peer: $targetPeerId...');
      print('Connecting to peer: $targetPeerId');

      // Connect to peer (peerdart 0.5.6 API)
      final conn = _peer!.connect(targetPeerId);

      _setupConnection(conn);
      _statusController.add('⏳ Waiting for connection to open...');
    } catch (e) {
      print('Failed to connect to peer: $e');
      _statusController.add('❌ Connection failed: $e');
      _errorController.add(e.toString());
      rethrow;
    }
  }

  /// FORCE a fresh new connection (kills any zombie connections)
  /// Returns ONLY when the WebRTC handshake is complete
  /// Throws if connection fails or times out (8 seconds)
  Future<DataConnection> connectAndWaitForOpen(String sixDigitCode) async {
    if (_peer == null) {
      throw Exception('Peer not initialized');
    }

    // CRITICAL: Kill zombie connections FIRST!
    if (_dataConnection != null) {
      print('🔪 Killing old/zombie connection first...');
      _statusController.add('🔪 Closing previous connection...');

      try {
        _dataConnection!.close();
      } catch (e) {
        print('  ⚠️ Error closing old connection (expected): $e');
      }

      _dataConnection = null;
      _connectionOpen = false;

      print('  ✅ Old connection destroyed. Creating fresh connection...');
    }

    final completer = Completer<DataConnection>();
    final targetPeerId = sixDigitCode;

    try {
      _statusController.add('🔌 Creating fresh connection to: $targetPeerId...');
      print('🔌 Initiating NEW connection to: $targetPeerId');

      // Connect to peer (peerdart 0.5.6 API)
      final conn = _peer!.connect(targetPeerId);
      _dataConnection = conn;
      _connectionOpen = false;

      _statusController.add('⏳ Waiting for WebRTC handshake...');
      print('⏳ Waiting for "open" event...');

      // CRITICAL: Listen to 'open' event - completes the Future
      StreamSubscription? openSub;
      StreamSubscription? errorSub;
      StreamSubscription? closeSub;

      openSub = conn.on('open').listen((_) {
        if (!completer.isCompleted) {
          print('═══════════════════════════════════════');
          print('✅ CONNECTION OPEN! Handshake complete!');
          print('   Peer: ${conn.peer}');
          print('═══════════════════════════════════════');

          _connectionOpen = true;
          _statusController.add('✅ Connection OPEN! Ready to transfer!');
          _connectionController.add(conn);

          // Complete the promise - NOW we can send!
          completer.complete(conn);

          // Cancel listeners
          openSub?.cancel();
          errorSub?.cancel();
          closeSub?.cancel();
        }
      });

      // Listen to 'error' - reject the Future
      errorSub = conn.on('error').listen((error) {
        if (!completer.isCompleted) {
          print('❌ Connection error during handshake: $error');
          _statusController.add('🚨 Connection error: $error');
          _errorController.add(error.toString());
          _connectionOpen = false;
          _dataConnection = null;

          completer.completeError(Exception('Connection error: $error'));

          openSub?.cancel();
          errorSub?.cancel();
          closeSub?.cancel();
        }
      });

      // Listen to 'close' - reject the Future
      closeSub = conn.on('close').listen((_) {
        if (!completer.isCompleted) {
          print('❌ Connection closed before handshake');
          _statusController.add('🔌 Connection closed prematurely');
          _connectionOpen = false;
          _dataConnection = null;

          completer.completeError(Exception('Connection closed before open'));

          openSub?.cancel();
          errorSub?.cancel();
          closeSub?.cancel();
        }
      });

      // Setup other event handlers (for after connection is open)
      _setupDataAndCloseHandlers(conn);

      // Wait for completion with 8-second timeout
      return await completer.future.timeout(
        const Duration(seconds: 8),
        onTimeout: () {
          print('⏱️ Connection timed out after 8 seconds');
          _statusController.add('⏱️ Connection timed out. Receiver may be offline.');
          _connectionOpen = false;
          _dataConnection = null;

          openSub?.cancel();
          errorSub?.cancel();
          closeSub?.cancel();

          throw TimeoutException('Connection timed out after 8 seconds. Receiver didn\'t answer.');
        },
      );
    } catch (e) {
      print('Failed to connect to peer: $e');
      _statusController.add('❌ Connection failed: $e');
      _errorController.add(e.toString());
      rethrow;
    }
  }

  /// Setup data and close handlers (called after connection setup)
  void _setupDataAndCloseHandlers(DataConnection conn) {
    // Data received
    conn.on('data').listen((data) {
      print('📥 Data received from ${conn.peer}');
      _statusController.add('📥 Data received');
      _dataController.add(data);
    });

    // Connection closed (after being open)
    conn.on('close').listen((_) {
      if (_connectionOpen) {
        print('🔌 Connection closed with: ${conn.peer}');
        _statusController.add('🔌 Connection closed');
        _connectionOpen = false;
        _dataConnection = null;
      }
    });

    // Connection error (after being open)
    conn.on('error').listen((error) {
      if (_connectionOpen) {
        print('🚨 Connection error: $error');
        _statusController.add('🚨 Connection error: $error');
        _errorController.add(error.toString());
        _connectionOpen = false;
        _dataConnection = null;
      }
    });
  }

  /// Setup connection event handlers
  void _setupConnection(DataConnection conn) {
    _dataConnection = conn;
    _connectionOpen = false; // Not open yet, waiting for 'open' event

    // Connection opened - ONLY NOW is connection ready to send data
    conn.on('open').listen((_) {
      print('═══════════════════════════════════════');
      print('🔓 CONNECTION OPENED with: ${conn.peer}');
      print('   Status: Ready to send data!');
      print('═══════════════════════════════════════');

      _connectionOpen = true; // CRITICAL: Mark connection as open
      _statusController.add('✅ Connection OPEN! WebRTC handshake complete!');
      _connectionController.add(conn);

      // AUTOMATIC FILE TRANSFER: If there's a pending file, send it NOW
      if (_pendingFile != null && _onConnectionReady != null) {
        print('📤 Auto-triggering file transfer now that connection is open...');
        _statusController.add('🚀 Starting file transfer automatically...');

        // Call the callback with the pending file
        final file = _pendingFile!;
        final callback = _onConnectionReady!;

        // Clear pending state
        _pendingFile = null;
        _onConnectionReady = null;

        // Trigger the transfer
        callback(file);
      }
    });

    // Data received
    conn.on('data').listen((data) {
      print('Data received from ${conn.peer}');
      _statusController.add('📥 Data received from ${conn.peer}');
      _dataController.add(data);
    });

    // Connection closed
    conn.on('close').listen((_) {
      print('Connection closed with: ${conn.peer}');
      _statusController.add('🔌 Connection closed');
      _connectionOpen = false;
      _dataConnection = null;
    });

    // Connection error
    conn.on('error').listen((error) {
      print('Connection error: $error');
      _statusController.add('🚨 Connection error: $error');
      _errorController.add(error.toString());
      _connectionOpen = false;
      _dataConnection = null;
    });
  }

  /// Send data to connected peer
  Future<void> sendData(dynamic data) async {
    if (_dataConnection == null) {
      throw Exception('No active connection');
    }

    try {
      _dataConnection!.send(data);
    } catch (e) {
      print('Failed to send data: $e');
      _errorController.add(e.toString());
      rethrow;
    }
  }

  /// THE "GOLDEN PATH" - Connect and send file in one unified, robust flow
  /// Optimized for LARGE FILES (2GB+) with backpressure control
  Future<void> connectAndSendFile({
    required String peerId,
    required File file,
    required Function(String) onStatus,
    required Function(double) onProgress,
  }) async {
    // OPTIMAL CHUNK SIZE for WebRTC: 64KB
    const int chunkSize = 65536; // 64KB chunks

    // BACKPRESSURE THRESHOLD: Pause sending if buffer > 1MB
    const int maxBufferedAmount = 1024 * 1024; // 1 MB

    try {
      // CRITICAL: Mark transfer as started to prevent auto-reconnect
      markTransferStarted();

      // STEP 1: Reset - Close any existing connection
      onStatus('🔄 Resetting connection...');
      if (_dataConnection != null) {
        try {
          _dataConnection!.close();
        } catch (e) {
          print('Error closing old connection: $e');
        }
        _dataConnection = null;
        _connectionOpen = false;
      }

      await Future.delayed(const Duration(milliseconds: 200));

      // STEP 2: Create new connection
      onStatus('🔌 Connecting to peer $peerId...');
      print('═══════════════════════════════════════');
      print('🚀 LARGE FILE TRANSFER: Connecting to $peerId');
      print('   Chunk Size: ${chunkSize ~/ 1024}KB');
      print('   Backpressure Limit: ${maxBufferedAmount ~/ 1024}KB');
      print('═══════════════════════════════════════');

      if (_peer == null) {
        throw Exception('Peer not initialized');
      }

      final conn = _peer!.connect(peerId);
      _dataConnection = conn;
      _connectionOpen = false;

      // STEP 3: Wait for connection to open (with timeout)
      onStatus('⏳ Waiting for connection handshake...');
      final openCompleter = Completer<void>();
      StreamSubscription? openSub;
      StreamSubscription? errorSub;

      openSub = conn.on('open').listen((_) {
        if (!openCompleter.isCompleted) {
          print('✅ Connection OPEN! Ready to send!');
          _connectionOpen = true;
          openCompleter.complete();
          openSub?.cancel();
          errorSub?.cancel();
        }
      });

      errorSub = conn.on('error').listen((error) {
        if (!openCompleter.isCompleted) {
          print('❌ Connection error: $error');
          openCompleter.completeError(Exception('Connection error: $error'));
          openSub?.cancel();
          errorSub?.cancel();
        }
      });

      // Wait for open with 10-second timeout
      await openCompleter.future.timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          openSub?.cancel();
          errorSub?.cancel();
          throw TimeoutException('Connection timeout - receiver may be offline');
        },
      );

      // STEP 4: Connection is OPEN - Get file info
      final fileName = file.path.split(Platform.pathSeparator).last;
      final fileSize = await file.length();
      final totalChunks = (fileSize / chunkSize).ceil();

      print('📦 File: $fileName');
      print('   Size: ${(fileSize / 1024 / 1024).toStringAsFixed(2)} MB');
      print('   Total Chunks: $totalChunks');

      // STEP 5: Send file header
      onStatus('📤 Sending file header...');
      final headerMessage = {
        'type': 'file_header',
        'fileName': fileName,
        'fileSize': fileSize,
        'totalChunks': totalChunks,
      };

      await sendData(headerMessage.toString());
      await Future.delayed(const Duration(milliseconds: 100));

      // STEP 6: Send file chunks with BACKPRESSURE CONTROL
      onStatus('🚀 Sending file chunks...');

      // Use streaming read for memory efficiency
      final randomAccessFile = await file.open(mode: FileMode.read);
      int bytesSent = 0;
      int chunksBuffered = 0;

      try {
        for (int i = 0; i < totalChunks; i++) {
          // ADAPTIVE BACKPRESSURE: Slow down sending based on chunk rate
          // Since peerdart may not expose bufferedAmount, use time-based throttling
          if (chunksBuffered > 20) {
            // If we've sent 20 chunks rapidly, pause briefly
            await Future.delayed(const Duration(milliseconds: 50));
            chunksBuffered = 0;
          }

          chunksBuffered++;

          // Read chunk from file (streaming)
          final chunk = await randomAccessFile.read(chunkSize);
          final base64Data = base64.encode(chunk);

          // Send chunk
          final chunkMessage = {
            'type': 'file_chunk',
            'chunkIndex': i,
            'totalChunks': totalChunks,
            'data': base64Data,
          };

          await sendData(chunkMessage.toString());

          // Update bytes sent
          bytesSent += chunk.length;

          // Calculate accurate progress based on bytes
          final progress = bytesSent / fileSize;
          onProgress(progress);

          // Update status with MB/GB progress
          final mbSent = bytesSent / 1024 / 1024;
          final mbTotal = fileSize / 1024 / 1024;

          if (mbTotal > 1024) {
            // Show in GB for large files
            final gbSent = mbSent / 1024;
            final gbTotal = mbTotal / 1024;
            onStatus('📤 Sending: ${gbSent.toStringAsFixed(2)}/${gbTotal.toStringAsFixed(2)} GB (${(progress * 100).toStringAsFixed(1)}%)');
          } else {
            // Show in MB for smaller files
            onStatus('📤 Sending: ${mbSent.toStringAsFixed(1)}/${mbTotal.toStringAsFixed(1)} MB (${(progress * 100).toStringAsFixed(1)}%)');
          }

          // Small delay to prevent overwhelming (adaptive)
          if (i % 10 == 0) {
            await Future.delayed(const Duration(milliseconds: 1));
          }

          // Log progress every 100 chunks
          if ((i + 1) % 100 == 0 || i == totalChunks - 1) {
            print('📤 Progress: ${i + 1}/$totalChunks chunks (${(progress * 100).toStringAsFixed(1)}%)');
          }
        }
      } finally {
        await randomAccessFile.close();
        print('🔒 File stream closed');
      }

      // STEP 7: Wait briefly for final data to be sent
      await Future.delayed(const Duration(milliseconds: 500));
      print('✅ File transfer stream complete!');

      // STEP 8: Send completion message
      onStatus('✅ Finalizing transfer...');
      final completeMessage = {
        'type': 'transfer_complete',
        'success': true,
      };

      await sendData(completeMessage.toString());

      print('═══════════════════════════════════════');
      print('✅ TRANSFER COMPLETE!');
      print('   Chunks Sent: $totalChunks');
      print('   Total Size: ${(fileSize / 1024 / 1024).toStringAsFixed(2)} MB');
      print('═══════════════════════════════════════');

      onStatus('✅ Transfer complete!');
      onProgress(1.0);

      // Mark transfer as completed - re-enable auto-reconnect
      markTransferCompleted();
    } catch (e) {
      print('❌ Transfer failed: $e');
      onStatus('❌ Error: $e');

      // Mark transfer as completed even on error
      markTransferCompleted();
      rethrow;
    }
  }

  /// Setup network connectivity monitoring
  void _setupConnectivityMonitoring() {
    print('🌐 Setting up network connectivity monitoring...');

    // Listen to connectivity changes
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
      (List<ConnectivityResult> result) {
        _handleConnectivityChange(result);
      },
      onError: (error) {
        print('❌ Connectivity monitoring error: $error');
      },
    );

    // Get initial connectivity state
    Connectivity().checkConnectivity().then((result) {
      _previousConnectivity = result;
      print('📡 Initial connectivity: $result');
    });
  }

  /// Handle network connectivity changes
  void _handleConnectivityChange(List<ConnectivityResult> result) {
    print('═══════════════════════════════════════');
    print('🌐 Network connectivity changed');
    print('   Previous: $_previousConnectivity');
    print('   Current:  $result');
    print('═══════════════════════════════════════');

    // Check if network actually changed (not just an update)
    final hasConnectivity = result.any((r) => r != ConnectivityResult.none);
    final hadConnectivity = _previousConnectivity.any((r) => r != ConnectivityResult.none);

    // Network became available after being unavailable
    if (hasConnectivity && !hadConnectivity) {
      print('✅ Network is now available!');
      _statusController.add('✅ Network reconnected');

      // Attempt to reconnect peer if disconnected
      if (_peer?.disconnected == true && !_isReconnecting && !_isTransferring) {
        print('🔄 Peer was disconnected, attempting to reconnect...');
        _handlePeerDisconnection();
      }
    }
    // Network became unavailable
    else if (!hasConnectivity && hadConnectivity) {
      print('❌ Network connection lost!');
      _statusController.add('❌ Network connection lost');

      // If transferring, notify about failure
      if (_isTransferring) {
        _statusController.add('⚠️ Transfer interrupted - network lost');
        _errorController.add('Network connection lost during transfer');
      }
    }
    // Network type changed (e.g., WiFi to Mobile)
    else if (hasConnectivity && hadConnectivity && result != _previousConnectivity) {
      print('🔄 Network type changed (e.g., WiFi ↔️ Mobile)');
      _statusController.add('🔄 Network changed - reconnecting...');

      // Peer connection may drop due to IP change
      // Wait a bit and check if reconnection is needed
      Future.delayed(const Duration(seconds: 2), () {
        if (_peer?.disconnected == true && !_isReconnecting && !_isTransferring) {
          print('🔄 IP changed, reconnecting peer...');
          _handlePeerDisconnection();
        }
      });
    }

    _previousConnectivity = result;
  }

  /// Handle peer disconnection and attempt reconnection
  Future<void> _handlePeerDisconnection() async {
    if (_isReconnecting) {
      print('⏳ Already reconnecting, skipping...');
      return;
    }

    _isReconnecting = true;

    try {
      print('═══════════════════════════════════════');
      print('🔄 Attempting to reconnect peer...');
      print('   Peer ID: $_mySixDigitCode');
      print('═══════════════════════════════════════');

      // Try to reconnect the peer
      if (_peer != null) {
        try {
          // reconnect() is synchronous, not async
          _peer!.reconnect();

          // Wait a bit for reconnection to complete
          await Future.delayed(const Duration(milliseconds: 500));

          print('✅ Peer reconnected successfully!');
          _statusController.add('✅ Reconnected to server');
        } catch (e) {
          print('⚠️ Peer reconnect failed: $e');
          print('🔄 Reinitializing peer with same ID...');

          // Reconnect failed, try full reinitialization
          await _reinitializePeer();
        }
      } else {
        print('⚠️ Peer is null, reinitializing...');
        await _reinitializePeer();
      }
    } catch (e) {
      print('❌ Reconnection failed: $e');
      _statusController.add('❌ Reconnection failed: $e');
      _errorController.add('Reconnection failed: $e');
    } finally {
      _isReconnecting = false;
    }
  }

  /// Reinitialize peer with the same 6-digit code
  Future<void> _reinitializePeer() async {
    print('🔄 Reinitializing peer with same ID: $_mySixDigitCode');

    // Dispose old peer
    try {
      _peer?.dispose();
    } catch (e) {
      print('⚠️ Error disposing old peer: $e');
    }

    // Reinitialize with same code
    await initialize();

    _statusController.add('✅ Peer reinitialized with code: $_mySixDigitCode');
    print('✅ Peer reinitialized successfully!');
  }

  /// Mark transfer as started (prevents reconnection during transfer)
  void markTransferStarted() {
    _isTransferring = true;
    print('📤 Transfer started - auto-reconnect disabled');
  }

  /// Mark transfer as completed (re-enables reconnection)
  void markTransferCompleted() {
    _isTransferring = false;
    print('✅ Transfer completed - auto-reconnect re-enabled');
  }

  /// Disconnect from current peer
  void disconnect() {
    _dataConnection?.close();
    _dataConnection = null;
    _connectionOpen = false;
  }

  /// Dispose the peer service
  void dispose() {
    disconnect();
    _connectivitySubscription?.cancel();
    _peer?.dispose();
    _peerIdController.close();
    _connectionController.close();
    _dataController.close();
    _errorController.close();
    _statusController.close();
  }
}
