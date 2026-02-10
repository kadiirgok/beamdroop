import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import '../providers/peer_provider.dart';
import '../theme/apple_theme.dart';

/// Clean Apple-Style Beam Screen
class BeamScreen extends ConsumerStatefulWidget {
  const BeamScreen({super.key});

  @override
  ConsumerState<BeamScreen> createState() => _BeamScreenState();
}

class _BeamScreenState extends ConsumerState<BeamScreen> {
  File? _selectedFile;
  String _sendStatus = '';
  double _sendProgress = 0.0;
  bool _isSending = false;
  final _receiverIdController = TextEditingController();

  @override
  void dispose() {
    _receiverIdController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        setState(() {
          _selectedFile = File(result.files.single.path!);
        });
      }
    } catch (e) {
      _showMessage('Error picking file', isError: true);
    }
  }

  Future<void> _sendFile() async {
    if (_selectedFile == null) {
      _showMessage('Please select a file first', isError: true);
      return;
    }

    final receiverId = _receiverIdController.text.trim();
    if (receiverId.length != 6) {
      _showMessage('Please enter a valid 6-digit ID', isError: true);
      return;
    }

    setState(() {
      _isSending = true;
      _sendProgress = 0.0;
      _sendStatus = 'Connecting...';
    });

    try {
      final peerService = ref.read(peerServiceProvider);

      await peerService.connectAndSendFile(
        peerId: receiverId,
        file: _selectedFile!,
        onStatus: (status) {
          if (mounted) setState(() => _sendStatus = status);
        },
        onProgress: (progress) {
          if (mounted) setState(() => _sendProgress = progress);
        },
      );

      if (mounted) {
        setState(() {
          _sendStatus = 'Transfer Complete';
          _sendProgress = 1.0;
          _isSending = false;
        });
        _showMessage('File sent successfully', isError: false);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _sendStatus = '';
          _isSending = false;
        });
        _showMessage('Transfer failed', isError: true);
      }
    }
  }

  void _showMessage(String message, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppleTheme.systemRed : AppleTheme.systemGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final myCode = ref.watch(myConnectionCodeProvider);

    return Scaffold(
      backgroundColor: AppleTheme.offWhite,
      body: CustomScrollView(
        slivers: [
          // iOS-style Large Title AppBar
          SliverAppBar(
            backgroundColor: AppleTheme.offWhite,
            expandedHeight: 100,
            floating: false,
            pinned: true,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'BeamDrop',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: 28,
                    ),
              ),
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
            ),
          ),

          // Content
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Connection Code Section
                Container(
                  decoration: AppleTheme.cardDecoration,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Code',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: AppleTheme.lightGrey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          myCode ?? '------',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                letterSpacing: 8,
                              ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Share this code with the sender',
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Divider Text
                Center(
                  child: Text(
                    'OR SEND A FILE',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),

                const SizedBox(height: 24),

                // File Selection
                if (_selectedFile != null)
                  Container(
                    decoration: AppleTheme.cardDecoration,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        FileIconContainer(
                          fileName: _selectedFile!.path.split(Platform.pathSeparator).last,
                          size: 48,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _selectedFile!.path.split(Platform.pathSeparator).last,
                                style: Theme.of(context).textTheme.bodyLarge,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              FutureBuilder<int>(
                                future: _selectedFile!.length(),
                                builder: (context, snapshot) {
                                  if (snapshot.hasData) {
                                    final mb = (snapshot.data! / 1024 / 1024).toStringAsFixed(1);
                                    return Text(
                                      '$mb MB',
                                      style: Theme.of(context).textTheme.bodyMedium,
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => _selectedFile = null),
                          icon: const Icon(Icons.close, color: AppleTheme.darkGrey),
                          iconSize: 20,
                        ),
                      ],
                    ),
                  )
                else
                  GestureDetector(
                    onTap: _isSending ? null : _pickFile,
                    child: Container(
                      decoration: AppleTheme.cardDecoration,
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppleTheme.appleBlue.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 32,
                              color: AppleTheme.appleBlue,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Select File',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 20),

                // Receiver ID Input
                Container(
                  decoration: AppleTheme.cardDecoration,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Receiver Code',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _receiverIdController,
                        enabled: !_isSending,
                        decoration: const InputDecoration(
                          hintText: '000000',
                          counterText: '',
                        ),
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              letterSpacing: 8,
                            ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Send Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isSending ? null : _sendFile,
                    child: _isSending
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: AppleTheme.white,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Sending...',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                            ],
                          )
                        : Text(
                            'Send File',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                  ),
                ),

                // Progress Indicator
                if (_isSending) ...[
                  const SizedBox(height: 16),
                  Container(
                    decoration: AppleTheme.cardDecoration,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: _sendProgress,
                            backgroundColor: AppleTheme.lightGrey,
                            valueColor: const AlwaysStoppedAnimation(AppleTheme.appleBlue),
                            minHeight: 6,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _sendStatus,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            Text(
                              '${(_sendProgress * 100).toInt()}%',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
