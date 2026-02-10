import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';
import '../models/transfer_state.dart';
import '../providers/peer_provider.dart';
import '../providers/transfer_provider.dart';
import 'connection_id_display.dart';
import 'transfer_progress_indicator.dart';

/// Receive file tab widget
class ReceiveTab extends ConsumerWidget {
  const ReceiveTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectionState = ref.watch(peerConnectionProvider);
    final myCode = ref.watch(myConnectionCodeProvider);
    final transferState = ref.watch(transferProvider);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          const Text(
            'Your Connection ID:',
            style: TextStyle(
              fontSize: 20,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),

          // Connection ID Display
          if (myCode != null)
            ConnectionIdDisplay(connectionId: myCode)
          else
            const Text(
              '------',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                letterSpacing: 8,
              ),
            ),

          const SizedBox(height: 16),

          Text(
            'Tap to copy',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),

          const SizedBox(height: 48),

          // Connection Status
          connectionState.when(
            disconnected: () => _buildStatus(
              icon: Icons.bluetooth_disabled,
              text: 'Initializing...',
              color: Colors.grey,
            ),
            connecting: (peerId) => _buildStatus(
              icon: Icons.bluetooth_searching,
              text: 'Connecting...',
              color: Colors.orange,
            ),
            connected: (remotePeerId, myPeerId, code) => _buildStatus(
              icon: Icons.bluetooth_connected,
              text: 'Connected to $remotePeerId',
              color: Colors.green,
            ),
            error: (message) => _buildStatus(
              icon: Icons.error,
              text: message,
              color: Colors.red,
            ),
            initializing: () => _buildStatus(
              icon: Icons.bluetooth_disabled,
              text: 'Initializing peer...',
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 48),

          // Transfer Status
          transferState.when(
            idle: () => Column(
              children: [
                Icon(
                  Icons.download,
                  size: 64,
                  color: Colors.grey[700],
                ),
                const SizedBox(height: 16),
                Text(
                  'Waiting for sender...',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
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
                    'Receiving $fileName...',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              );
            },
            completed: (fileName, totalBytes, duration, savedPath) {
              // Determine save location message based on platform
              final saveMessage = Platform.isAndroid || Platform.isIOS
                  ? '📱 Saved to Gallery'
                  : '💾 Saved to Downloads/BeamDrop';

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
                    saveMessage,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    fileName,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                    ),
                  ),
                  if (savedPath != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      savedPath,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 24),

                  // OPEN FILE BUTTON
                  if (savedPath != null)
                    ElevatedButton.icon(
                      onPressed: () async {
                        try {
                          final result = await OpenFilex.open(savedPath);
                          print('Open file result: ${result.message}');

                          if (result.type != ResultType.done && context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Could not open file: ${result.message}'),
                                backgroundColor: Colors.orange,
                              ),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Error opening file: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      },
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('OPEN FILE'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      ),
                    ),

                  const SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: () {
                      ref.read(transferProvider.notifier).reset();
                    },
                    child: const Text('Receive Another'),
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
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      ref.read(transferProvider.notifier).reset();
                    },
                    child: const Text('Try Again'),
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
                    'Preparing to receive...',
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
                    'Verifying file...',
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

  Widget _buildStatus({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 12),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
