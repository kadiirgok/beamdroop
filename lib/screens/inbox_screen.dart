import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/transfer_item.dart';
import '../providers/transfer_history_provider.dart';
import '../theme/apple_theme.dart';

/// Production-Ready Cupertino Inbox Screen
class InboxScreen extends ConsumerWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyServiceAsync = ref.watch(transferHistoryServiceProvider);

    return CupertinoPageScaffold(
      backgroundColor: AppleTheme.offWhite,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppleTheme.offWhite,
        border: null,
        middle: const Text(
          'Received',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppleTheme.black,
          ),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => _showClearAllDialog(context, ref),
          child: const Text(
            'Clear',
            style: TextStyle(color: AppleTheme.appleBlue),
          ),
        ),
      ),
      child: SafeArea(
        child: historyServiceAsync.when(
          data: (historyService) {
            return ValueListenableBuilder(
              valueListenable: historyService.box.listenable(),
              builder: (context, Box<TransferItem> box, _) {
                final items = historyService.getAll(); // Already sorted newest first

                if (items.isEmpty) {
                  return _buildEmptyState(context);
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return _FileCard(
                      item: items[index],
                      onSave: () => _saveOrShareFile(context, ref, items[index]),
                      onOpen: () => _openFile(context, items[index]),
                      onDelete: () => _deleteItem(context, ref, items[index]),
                    );
                  },
                );
              },
            );
          },
          loading: () => const Center(
            child: CupertinoActivityIndicator(radius: 14),
          ),
          error: (error, stack) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  CupertinoIcons.exclamationmark_triangle,
                  size: 48,
                  color: AppleTheme.systemRed,
                ),
                const SizedBox(height: 16),
                Text(
                  'Error loading files',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: AppleTheme.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppleTheme.darkGrey,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppleTheme.lightGrey,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              CupertinoIcons.tray,
              size: 40,
              color: AppleTheme.darkGrey,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'No Files',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppleTheme.black,
            ),
          ),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 60),
            child: Text(
              'Files you receive will appear here',
              style: TextStyle(
                fontSize: 15,
                color: AppleTheme.darkGrey,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  /// Smart Save/Share: Gallery for media, Share for documents
  Future<void> _saveOrShareFile(
    BuildContext context,
    WidgetRef ref,
    TransferItem item,
  ) async {
    try {
      final historyService = await ref.read(transferHistoryServiceProvider.future);
      final message = await historyService.saveToStorage(item);

      if (context.mounted) {
        _showSuccessSnackBar(context, message);
      }
    } on MissingPluginException {
      // Critical: Plugin not registered
      if (context.mounted) {
        _showPluginErrorDialog(context);
      }
    } on PlatformException catch (e) {
      if (context.mounted) {
        _showErrorSnackBar(context, 'Platform error: ${e.message ?? e.code}');
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackBar(context, 'Failed: $e');
      }
    }
  }

  /// Open file with default app
  Future<void> _openFile(BuildContext context, TransferItem item) async {
    try {
      final result = await OpenFilex.open(item.filePath);

      if (result.type != ResultType.done && context.mounted) {
        _showErrorSnackBar(context, 'Could not open: ${result.message}');
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackBar(context, 'Error opening file: $e');
      }
    }
  }

  /// Delete file and remove from history
  Future<void> _deleteItem(
    BuildContext context,
    WidgetRef ref,
    TransferItem item,
  ) async {
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Delete File?'),
        content: Text('Delete "${item.fileName}"?'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        final historyService = await ref.read(transferHistoryServiceProvider.future);
        await historyService.deleteWithFile(item);

        if (context.mounted) {
          _showSuccessSnackBar(context, 'File deleted');
        }
      } catch (e) {
        if (context.mounted) {
          _showErrorSnackBar(context, 'Error: $e');
        }
      }
    }
  }

  /// Clear all files dialog
  Future<void> _showClearAllDialog(BuildContext context, WidgetRef ref) async {
    final historyServiceAsync = ref.read(transferHistoryServiceProvider);
    final historyService = historyServiceAsync.value;
    if (historyService == null) return;

    final items = historyService.getAll();
    if (items.isEmpty) return;

    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Clear All Files?'),
        content: Text('Delete all ${items.length} files?'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete All'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      try {
        for (final item in items) {
          await historyService.deleteWithFile(item);
        }
        if (context.mounted) {
          _showSuccessSnackBar(context, 'All files deleted');
        }
      } catch (e) {
        if (context.mounted) {
          _showErrorSnackBar(context, 'Error: $e');
        }
      }
    }
  }

  /// Show MissingPluginException dialog
  void _showPluginErrorDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Plugin Error'),
        content: const Text(
          'The sharing plugin is not properly initialized.\n\n'
          'Please reinstall the app to activate the sharing plugin.',
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  /// Show success snackbar (Material widget for compatibility)
  void _showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppleTheme.systemGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Show error snackbar
  void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppleTheme.systemRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}

/// File Card Widget - Cupertino Style
class _FileCard extends StatelessWidget {
  final TransferItem item;
  final VoidCallback onSave;
  final VoidCallback onOpen;
  final VoidCallback onDelete;

  const _FileCard({
    required this.item,
    required this.onSave,
    required this.onOpen,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppleTheme.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Main content (tap to open)
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: onOpen,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // File icon
                  _buildFileIcon(),
                  const SizedBox(width: 16),

                  // File info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.fileName,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w400,
                            color: AppleTheme.black,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${item.formattedSize} • ${item.formattedDateTime}',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppleTheme.darkGrey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Status indicator
                  if (item.isSaved)
                    const Icon(
                      CupertinoIcons.check_mark_circled_solid,
                      color: AppleTheme.systemGreen,
                      size: 24,
                    )
                  else
                    const Icon(
                      CupertinoIcons.chevron_forward,
                      color: AppleTheme.darkGrey,
                      size: 20,
                    ),
                ],
              ),
            ),
          ),

          // Action buttons (only show if not saved)
          if (!item.isSaved)
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppleTheme.lightGrey, width: 0.5),
                ),
              ),
              child: Row(
                children: [
                  // Save/Share button
                  Expanded(
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      onPressed: onSave,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _getSaveIcon(),
                            size: 18,
                            color: AppleTheme.appleBlue,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _getSaveButtonText(),
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppleTheme.appleBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Divider
                  Container(
                    width: 0.5,
                    height: 44,
                    color: AppleTheme.lightGrey,
                  ),

                  // Delete button
                  Expanded(
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      onPressed: onDelete,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            CupertinoIcons.trash,
                            size: 18,
                            color: AppleTheme.systemRed,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Delete',
                            style: TextStyle(
                              fontSize: 15,
                              color: AppleTheme.systemRed,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// Build file icon based on extension
  Widget _buildFileIcon() {
    final extension = item.fileName.split('.').last.toLowerCase();
    final iconData = _getIconForExtension(extension);
    final color = _getColorForExtension(extension);

    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        iconData,
        size: 26,
        color: color,
      ),
    );
  }

  /// Get Cupertino icon for file extension
  IconData _getIconForExtension(String extension) {
    switch (extension) {
      // Video
      case 'mp4':
      case 'mov':
      case 'avi':
      case 'mkv':
      case 'flv':
      case 'wmv':
      case 'webm':
        return CupertinoIcons.film;

      // Image
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
      case 'bmp':
      case 'webp':
        return CupertinoIcons.photo;

      // Audio
      case 'mp3':
      case 'wav':
      case 'flac':
      case 'aac':
      case 'm4a':
        return CupertinoIcons.music_note;

      // Document
      case 'pdf':
        return CupertinoIcons.doc_text;
      case 'doc':
      case 'docx':
      case 'txt':
        return CupertinoIcons.doc;

      // Archive
      case 'zip':
      case 'rar':
      case '7z':
        return CupertinoIcons.archivebox;

      // Default
      default:
        return CupertinoIcons.doc;
    }
  }

  /// Get color for file extension
  Color _getColorForExtension(String extension) {
    switch (extension) {
      case 'mp4':
      case 'mov':
      case 'avi':
      case 'mkv':
        return const Color(0xFF5856D6); // Purple
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
        return AppleTheme.appleBlue; // Blue
      case 'mp3':
      case 'wav':
      case 'flac':
        return const Color(0xFFFF2D55); // Pink
      case 'pdf':
        return AppleTheme.systemRed; // Red
      case 'zip':
      case 'rar':
      case '7z':
        return const Color(0xFFFF9500); // Orange
      default:
        return AppleTheme.darkGrey; // Grey
    }
  }

  /// Determine if file is media (image/video)
  bool _isMediaFile() {
    final extension = item.fileName.split('.').last.toLowerCase();
    return [
      'jpg',
      'jpeg',
      'png',
      'gif',
      'bmp',
      'webp',
      'mp4',
      'mov',
      'avi',
      'mkv',
      'flv',
      'wmv',
      'webm'
    ].contains(extension);
  }

  /// Get save button text based on file type
  String _getSaveButtonText() {
    return _isMediaFile() ? 'Save to Photos' : 'Share';
  }

  /// Get save button icon based on file type
  IconData _getSaveIcon() {
    return _isMediaFile()
        ? CupertinoIcons.photo_on_rectangle
        : CupertinoIcons.share;
  }
}
