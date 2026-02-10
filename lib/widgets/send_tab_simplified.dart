import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import '../providers/peer_provider.dart';

/// SIMPLIFIED Send Tab - No complex state management, just works!
class SendTabSimplified extends ConsumerStatefulWidget {
  const SendTabSimplified({super.key});

  @override
  ConsumerState<SendTabSimplified> createState() => _SendTabSimplifiedState();
}

class _SendTabSimplifiedState extends ConsumerState<SendTabSimplified> {
  File? _selectedFile;
  String _status = 'Ready';
  double _progress = 0.0;
  bool _isSending = false;
  final _receiverIdController = TextEditingController();

  @override
  void dispose() {
    _receiverIdController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    try {
      // SIMPLE: Allow ANY file type for testing
      final result = await FilePicker.platform.pickFiles(
        type: FileType.any, // No restrictions - test with anything!
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        setState(() {
          _selectedFile = File(result.files.single.path!);
          _status = 'File selected: ${result.files.single.name}';
        });
      }
    } catch (e) {
      setState(() {
        _status = 'Error picking file: $e';
      });
    }
  }

  Future<void> _sendFile() async {
    if (_selectedFile == null) {
      _showError('Please select a file first');
      return;
    }

    final receiverId = _receiverIdController.text.trim();
    if (receiverId.length != 6) {
      _showError('Please enter a valid 6-digit ID');
      return;
    }

    setState(() {
      _isSending = true;
      _progress = 0.0;
      _status = 'Connecting...';
    });

    try {
      final peerService = ref.read(peerServiceProvider);

      // THE "GOLDEN PATH" - Single unified flow
      await peerService.connectAndSendFile(
        peerId: receiverId,
        file: _selectedFile!,
        onStatus: (status) {
          if (mounted) {
            setState(() {
              _status = status;
            });
          }
        },
        onProgress: (progress) {
          if (mounted) {
            setState(() {
              _progress = progress;
            });
          }
        },
      );

      // Success!
      if (mounted) {
        setState(() {
          _status = 'Transfer Complete! ✅';
          _progress = 1.0;
          _isSending = false;
        });

        _showSuccess('File sent successfully!');
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _status = 'Error: $e';
          _isSending = false;
        });

        _showError('Transfer failed: $e');
      }
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final myCode = ref.watch(myConnectionCodeProvider);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // My Connection Code
            if (myCode != null) ...[
              Text(
                'Your Connection Code:',
                style: TextStyle(color: Colors.grey[400]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                myCode,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
            ],

            // Step 1: Pick File
            ElevatedButton.icon(
              onPressed: _isSending ? null : _pickFile,
              icon: const Icon(Icons.folder_open, size: 28),
              label: const Text(
                'Pick File',
                style: TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
                backgroundColor: Colors.blue,
              ),
            ),

            const SizedBox(height: 16),

            // Selected file info
            if (_selectedFile != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Selected: ${_selectedFile!.path.split(Platform.pathSeparator).last}',
                      style: const TextStyle(color: Colors.white),
                    ),
                    FutureBuilder<int>(
                      future: _selectedFile!.length(),
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          final mb = (snapshot.data! / 1024 / 1024).toStringAsFixed(2);
                          return Text(
                            'Size: $mb MB',
                            style: TextStyle(color: Colors.grey[400]),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 24),

            // Step 2: Enter Receiver ID
            TextField(
              controller: _receiverIdController,
              enabled: !_isSending,
              decoration: InputDecoration(
                labelText: 'Receiver\'s 6-Digit Code',
                hintText: 'Enter 6 digits',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.tag),
                filled: true,
                fillColor: Colors.grey[850],
              ),
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 8,
              ),
            ),

            const SizedBox(height: 24),

            // Step 3: Send Button
            ElevatedButton.icon(
              onPressed: _isSending ? null : _sendFile,
              icon: _isSending
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.send, size: 28),
              label: Text(
                _isSending ? 'SENDING...' : 'SEND FILE',
                style: const TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
                backgroundColor: Colors.green,
              ),
            ),

            const SizedBox(height: 24),

            // Status Display
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[850],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[700]!),
              ),
              child: Column(
                children: [
                  Text(
                    _status,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (_isSending) ...[
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: _progress,
                      backgroundColor: Colors.grey[700],
                      color: Colors.blue,
                      minHeight: 8,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${(_progress * 100).toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
