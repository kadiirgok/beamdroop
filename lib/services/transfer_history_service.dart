import 'dart:io';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import '../models/transfer_item.dart';
import 'package:gal/gal.dart';
import 'package:share_plus/share_plus.dart';

/// Service to manage transfer history using Hive
class TransferHistoryService {
  static const String _boxName = 'transfers';
  Box<TransferItem>? _box;

  /// Initialize Hive and open the transfers box
  Future<void> initialize() async {
    if (_box != null) return; // Already initialized

    final box = await Hive.openBox<TransferItem>(_boxName);
    _box = box;
    print('✅ Transfer history initialized: ${box.length} items');
  }

  /// Get the transfers box
  Box<TransferItem> get box {
    if (_box == null) {
      throw Exception('TransferHistoryService not initialized');
    }
    return _box!;
  }

  /// Get all transfers sorted by receivedAt (newest first)
  List<TransferItem> getAll() {
    final items = box.values.toList();
    items.sort((a, b) => b.receivedAt.compareTo(a.receivedAt));
    return items;
  }

  /// Add a new transfer item
  Future<void> add(TransferItem item) async {
    await box.put(item.id, item);
    print('📝 Added transfer to history: ${item.fileName}');
  }

  /// Update an existing transfer item
  Future<void> update(TransferItem item) async {
    await box.put(item.id, item);
    print('📝 Updated transfer: ${item.fileName}');
  }

  /// Delete a transfer item
  Future<void> delete(String id) async {
    await box.delete(id);
    print('🗑️ Deleted transfer: $id');
  }

  /// Delete a transfer and its file
  Future<void> deleteWithFile(TransferItem item) async {
    try {
      // Delete file from disk
      final file = File(item.filePath);
      if (await file.exists()) {
        await file.delete();
        print('🗑️ Deleted file: ${item.filePath}');
      }

      // Delete from Hive
      await delete(item.id);
    } catch (e) {
      print('❌ Error deleting file: $e');
      rethrow;
    }
  }

  /// Save file to Gallery (Mobile) or Downloads (Desktop)
  Future<String> saveToStorage(TransferItem item) async {
    try {
      final file = File(item.filePath);
      if (!await file.exists()) {
        throw Exception('File not found: ${item.filePath}');
      }

      if (Platform.isAndroid || Platform.isIOS) {
        // Mobile: Determine file type
        final extension = item.fileName.split('.').last.toLowerCase();

        if (['mp4', 'mov', 'avi', 'mkv', 'flv', 'wmv', 'webm'].contains(extension)) {
          // Video: Save to Gallery
          await Gal.putVideo(item.filePath, album: 'BeamDrop');
          print('✅ Saved video to Gallery: ${item.fileName}');

          final updatedItem = item.copyWith(isSaved: true);
          await update(updatedItem);

          return 'Saved to Photos';

        } else if (['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(extension)) {
          // Image: Save to Gallery
          await Gal.putImage(item.filePath, album: 'BeamDrop');
          print('✅ Saved image to Gallery: ${item.fileName}');

          final updatedItem = item.copyWith(isSaved: true);
          await update(updatedItem);

          return 'Saved to Photos';

        } else {
          // Other files: Open share sheet
          print('📤 Opening share sheet for: ${item.fileName}');
          final result = await Share.shareXFiles(
            [XFile(item.filePath)],
            text: 'Save ${item.fileName}',
            subject: item.fileName,
          );

          // Mark as saved if user shared it
          if (result.status == ShareResultStatus.success) {
            final updatedItem = item.copyWith(isSaved: true);
            await update(updatedItem);
            print('✅ File shared: ${item.fileName}');
            return 'Shared successfully';
          } else {
            print('ℹ️ Share dismissed: ${item.fileName}');
            return 'Share cancelled';
          }
        }
      } else {
        // Desktop: Copy to Downloads folder
        final downloadsDir = await getDownloadsDirectory();
        if (downloadsDir == null) {
          throw Exception('Could not access Downloads folder');
        }

        final beamDropDir = Directory('${downloadsDir.path}/BeamDrop');
        if (!await beamDropDir.exists()) {
          await beamDropDir.create(recursive: true);
        }

        final targetPath = '${beamDropDir.path}/${item.fileName}';
        await file.copy(targetPath);
        print('✅ Saved to Downloads: $targetPath');

        // Update item
        final updatedItem = item.copyWith(isSaved: true);
        await update(updatedItem);

        return 'Saved to Downloads/BeamDrop';
      }
    } catch (e) {
      print('❌ Error saving file: $e');
      rethrow;
    }
  }

  /// Clear all transfers
  Future<void> clearAll() async {
    await box.clear();
    print('🗑️ Cleared all transfers');
  }

  /// Dispose the service
  Future<void> dispose() async {
    await _box?.close();
    _box = null;
  }
}
