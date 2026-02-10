import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import '../models/transfer_state.dart';
import '../providers/ui_provider.dart';
import '../providers/transfer_provider.dart';
import '../providers/peer_provider.dart';
import 'transfer_progress_indicator.dart';

/// Send file tab widget
class SendTab extends ConsumerWidget {
  const SendTab({super.key});

  Future<void> _pickVideo(WidgetRef ref, BuildContext context) async {
    try {
      // WINDOWS FIX: Native filters are buggy - use FileType.any and validate manually
      // This shows ALL files, bypassing Windows' broken native video filter
      final result = await FilePicker.platform.pickFiles(
        type: FileType.any, // Show all files
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final extension = result.files.single.extension?.toLowerCase();

        // Allowed video extensions
        const videoExtensions = [
          'mp4', 'mov', 'avi', 'mkv', 'webm', 'wmv', 'flv', 'm4v', 'mpg', 'mpeg', 'ts', 'mts', 'm2ts', '3gp'
        ];

        // Manual validation - check if it's a valid video
        if (extension != null && videoExtensions.contains(extension)) {
          // Valid video - proceed
          ref.read(selectedFileProvider.notifier).setFile(file);
        } else {
          // Invalid file - show error
          if (context.mounted) {
            _showInvalidFileError(context, extension);
          }
        }
      }
    } catch (e) {
      print('Error picking file: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  void _showInvalidFileError(BuildContext context, String? extension) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Invalid File Type'),
        content: Text(
          extension != null
              ? 'The selected file (.$extension) is not a valid video format.\n\n'
                  'Please select a video file:\n'
                  'mp4, mov, avi, mkv, webm, wmv, etc.'
              : 'Please select a valid video file!\n\n'
                  'Supported formats: mp4, avi, mov, mkv, webm, wmv',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _sendFile(BuildContext context, WidgetRef ref) async {
    final selectedFile = ref.read(selectedFileProvider);
    final receiverId = ref.read(receiverIdInputProvider);

    if (selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a video first')),
      );
      return;
    }

    if (receiverId.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 6-digit ID')),
      );
      return;
    }

    try {
      final peerService = ref.read(peerServiceProvider);

      // ✅ FORCE FRESH CONNECTION STRATEGY (Kills Zombie Connections!)
      // ALWAYS create a new connection, NEVER reuse old/stale ones
      print('═══════════════════════════════════════');
      print('🔵 FORCE RECONNECT MODE');
      print('   Receiver ID: $receiverId');
      print('   Killing any zombie connections...');
      print('═══════════════════════════════════════');

      // STEP 1: Force fresh connection and WAIT for 'open' (blocks here)
      final connection = await peerService.connectAndWaitForOpen(receiverId);

      // STEP 2: Connection is NOW guaranteed to be OPEN and FRESH!
      print('═══════════════════════════════════════');
      print('🟢 FRESH CONNECTION ESTABLISHED!');
      print('   Peer ID: ${connection.peer}');
      print('   Status: Ready to send data!');
      print('═══════════════════════════════════════');

      // STEP 3: Send file - connection is GUARANTEED to be fresh and ready
      print('📤 Starting file transfer with fresh channel...');
      await ref.read(transferProvider.notifier).sendFile(selectedFile);

      print('✅ Transfer initiated successfully!');
    } catch (e) {
      print('❌ Error in _sendFile: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFile = ref.watch(selectedFileProvider);
    final receiverId = ref.watch(receiverIdInputProvider);
    final transferState = ref.watch(transferProvider);
    final isConnected = ref.watch(isConnectedProvider);
    final connectionState = ref.watch(peerConnectionProvider);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          // Step 1: Pick Video
          ElevatedButton.icon(
            onPressed: transferState is TransferStateTransferring
                ? null
                : () => _pickVideo(ref, context),
            icon: const Icon(Icons.video_library, size: 28),
            label: const Text(
              'Pick Video',
              style: TextStyle(fontSize: 18),
            ),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
            ),
          ),

          if (selectedFile != null) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[850],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.videocam, color: Colors.blueAccent),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      selectedFile.path.split(Platform.pathSeparator).last,
                      style: const TextStyle(fontSize: 16),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Step 2: Enter Receiver ID
            SizedBox(
              width: 300,
              child: TextField(
                enabled: transferState is! TransferStateTransferring,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 32,
                  letterSpacing: 12,
                  fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  labelText: 'Receiver Connection ID',
                  hintText: '000000',
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[700]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                ),
                onChanged: (value) {
                  ref.read(receiverIdInputProvider.notifier).setValue(value);
                },
              ),
            ),

            const SizedBox(height: 32),

            // Step 3: Beam It Button
            connectionState.when(
              disconnected: () => _buildBeamButton(context, ref, transferState, false),
              connecting: (targetPeerId) => _buildConnectingIndicator(),
              connected: (remotePeerId, myPeerId, code) =>
                  _buildBeamButton(context, ref, transferState, true),
              error: (message) => _buildErrorButton(message),
              initializing: () => _buildBeamButton(context, ref, transferState, false),
            ),
          ],

          const SizedBox(height: 24),

          // STATUS DISPLAY - Real-time debugging info
          _buildStatusDisplay(ref),

          const SizedBox(height: 24),

          // Progress Indicator
          transferState.when(
            idle: () => const SizedBox.shrink(),
            transferring: (fileName, totalBytes, transferredBytes, _) {
              final progress = totalBytes > 0 ? transferredBytes / totalBytes : 0.0;
              return Column(
                children: [
                  TransferProgressIndicator(
                    progress: progress,
                    bytesTransferred: transferredBytes,
                    totalBytes: totalBytes,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Sending $fileName...',
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              );
            },
            completed: (fileName, totalBytes, duration, savedPath) {
              return Column(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 80,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Transfer Complete!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sent: $fileName',
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              );
            },
            failed: (error) {
              return Column(
                children: [
                  const Icon(
                    Icons.error,
                    color: Colors.red,
                    size: 80,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Transfer Failed',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    error,
                    style: TextStyle(color: Colors.grey[400]),
                    textAlign: TextAlign.center,
                  ),
                ],
              );
            },
            preparingFile: (fileName) {
              return Column(
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(
                    'Preparing file...',
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              );
            },
            verifying: (fileName) {
              return Column(
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(
                    'Verifying...',
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      ),
    );
  }

  /// Build real-time status display for debugging
  Widget _buildStatusDisplay(WidgetRef ref) {
    // Watch both status streams
    final peerStatus = ref.watch(peerStatusStreamProvider);
    final transferStatus = ref.watch(transferStatusStreamProvider);

    // Get the most recent status message
    String statusMessage = 'Idle';
    Color statusColor = Colors.grey;

    transferStatus.whenData((msg) {
      statusMessage = msg;
      if (msg.contains('❌') || msg.contains('Failed')) {
        statusColor = Colors.red;
      } else if (msg.contains('✅') || msg.contains('complete')) {
        statusColor = Colors.green;
      } else if (msg.contains('📤') || msg.contains('Sending')) {
        statusColor = Colors.blue;
      } else if (msg.contains('🔐') || msg.contains('Calculating')) {
        statusColor = Colors.orange;
      } else {
        statusColor = Colors.yellow;
      }
    });

    peerStatus.whenData((msg) {
      // Peer status takes precedence if it's an error or important message
      if (msg.contains('❌') || msg.contains('error') || msg.contains('✅') || msg.contains('Connecting')) {
        statusMessage = msg;
        if (msg.contains('❌') || msg.contains('error')) {
          statusColor = Colors.red;
        } else if (msg.contains('✅') || msg.contains('OPEN')) {
          statusColor = Colors.green;
        } else if (msg.contains('🔌') || msg.contains('Connecting')) {
          statusColor = Colors.orange;
        }
      }
    });

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: statusColor.withOpacity(0.5),
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.info_outline,
                color: statusColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'Status',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            statusMessage,
            style: TextStyle(
              color: statusColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// Build BEAM IT button based on state
  Widget _buildBeamButton(
    BuildContext context,
    WidgetRef ref,
    TransferState transferState,
    bool isConnected,
  ) {
    final isTransferring = transferState is TransferStateTransferring;

    return ElevatedButton(
      onPressed: isTransferring ? null : () => _sendFile(context, ref),
      style: ElevatedButton.styleFrom(
        backgroundColor: isConnected ? Colors.green : Colors.blue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: Text(
        isConnected ? 'BEAM IT! 🚀' : 'CONNECT & BEAM 🚀',
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
    );
  }

  /// Build connecting indicator
  Widget _buildConnectingIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(width: 16),
          const Text(
            'CONNECTING...',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  /// Build error button
  Widget _buildErrorButton(String errorMessage) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red, width: 2),
      ),
      child: Column(
        children: [
          const Icon(Icons.error, color: Colors.red, size: 32),
          const SizedBox(height: 8),
          Text(
            'Connection Error',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            errorMessage,
            style: TextStyle(color: Colors.red[300]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
