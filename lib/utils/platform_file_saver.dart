import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:saver_gallery/saver_gallery.dart';
import 'constants.dart';

/// Platform-aware file saver
/// - Mobile: Saves to Gallery using saver_gallery
/// - Desktop: Saves to Downloads folder using path_provider
class PlatformFileSaver {
  /// Save received file based on platform
  static Future<FileSaveResult> saveReceivedFile({
    required File sourceFile,
    required String fileName,
  }) async {
    if (kIsWeb) {
      throw UnsupportedError('Web platform is not supported for file saving');
    }

    // Detect platform
    if (Platform.isAndroid || Platform.isIOS) {
      return await _saveMobile(sourceFile, fileName);
    } else if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
      return await _saveDesktop(sourceFile, fileName);
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  /// Save to mobile gallery (Android/iOS)
  static Future<FileSaveResult> _saveMobile(File sourceFile, String fileName) async {
    try {
      final result = await SaverGallery.saveFile(
        filePath: sourceFile.path,
        fileName: fileName,
        androidRelativePath: kAndroidVideoPath,
        skipIfExists: false,
      );

      if (result.isSuccess) {
        return FileSaveResult.success(
          message: 'Video saved to Gallery',
          path: sourceFile.path,
        );
      } else {
        return FileSaveResult.failure(
          message: 'Failed to save to gallery',
        );
      }
    } catch (e) {
      return FileSaveResult.failure(message: 'Error saving to gallery: $e');
    }
  }

  /// Save to desktop downloads folder (Windows/macOS/Linux)
  static Future<FileSaveResult> _saveDesktop(File sourceFile, String fileName) async {
    try {
      // Get downloads directory
      final downloadsDir = await getDownloadsDirectory();
      if (downloadsDir == null) {
        // Fallback to documents directory
        final docsDir = await getApplicationDocumentsDirectory();
        return await _saveToDirectory(sourceFile, fileName, docsDir.path);
      }

      return await _saveToDirectory(sourceFile, fileName, downloadsDir.path);
    } catch (e) {
      return FileSaveResult.failure(message: 'Error saving to Downloads: $e');
    }
  }

  /// Save file to specific directory
  static Future<FileSaveResult> _saveToDirectory(
    File sourceFile,
    String fileName,
    String directoryPath,
  ) async {
    try {
      // Create BeamDrop subfolder
      final beamDropDir = Directory('$directoryPath/BeamDrop');
      if (!await beamDropDir.exists()) {
        await beamDropDir.create(recursive: true);
      }

      // Add timestamp to avoid conflicts
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final extension = fileName.split('.').last;
      final baseName = fileName.replaceAll('.$extension', '');
      final finalFileName = '${baseName}_$timestamp.$extension';

      // Copy file to destination
      final destinationPath = '${beamDropDir.path}/$finalFileName';
      final destinationFile = await sourceFile.copy(destinationPath);

      // Delete source temp file
      if (await sourceFile.exists()) {
        await sourceFile.delete();
      }

      return FileSaveResult.success(
        message: 'Saved to Downloads/BeamDrop',
        path: destinationFile.path,
      );
    } catch (e) {
      return FileSaveResult.failure(message: 'Error copying file: $e');
    }
  }
}

/// Result of save operation
class FileSaveResult {
  final bool success;
  final String message;
  final String? path;

  FileSaveResult._({
    required this.success,
    required this.message,
    this.path,
  });

  factory FileSaveResult.success({
    required String message,
    String? path,
  }) {
    return FileSaveResult._(
      success: true,
      message: message,
      path: path,
    );
  }

  factory FileSaveResult.failure({
    required String message,
  }) {
    return FileSaveResult._(
      success: false,
      message: message,
    );
  }
}
