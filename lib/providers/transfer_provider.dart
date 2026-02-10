import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/transfer_state.dart';
import '../services/file_transfer_service.dart';
import '../utils/platform_file_saver.dart';
import 'peer_provider.dart';

part 'transfer_provider.g.dart';

/// Provider for current transfer state
@riverpod
class Transfer extends _$Transfer {
  @override
  TransferState build() {
    // Listen to the async fileTransferService provider
    // When it loads, set up stream listeners
    ref.listen(fileTransferServiceProvider, (previous, next) {
      next.whenData((service) {
        // Listen to progress updates
        service.progressStream.listen((progress) {
          state.maybeWhen(
            transferring: (fileName, totalBytes, _, startTime) {
              final transferredBytes = (progress * totalBytes).toInt();
              state = TransferState.transferring(
                fileName: fileName,
                totalBytes: totalBytes,
                transferredBytes: transferredBytes,
                startTime: startTime,
              );
            },
            orElse: () {},
          );
        });

        // Listen to status updates
        service.statusStream.listen((status) {
          if (status.contains('Preparing')) {
            state = TransferState.preparingFile(fileName: '');
          } else if (status.contains('Verifying')) {
            state = TransferState.verifying(fileName: '');
          }
        });

        // Listen to completion
        service.completeStream.listen((file) {
          _handleFileReceived(file);
        });

        // Listen to errors
        service.errorStream.listen((error) {
          state = TransferState.failed(errorMessage: error);
        });
      });
    });

    return const TransferState.idle();
  }

  /// Send a file to connected peer
  Future<void> sendFile(File file) async {
    try {
      final fileName = file.path.split(Platform.pathSeparator).last;
      final fileSize = await file.length();

      state = TransferState.transferring(
        fileName: fileName,
        totalBytes: fileSize,
        transferredBytes: 0,
        startTime: DateTime.now(),
      );

      // Await the async provider to get the actual service
      final fileTransferService = await ref.read(fileTransferServiceProvider.future);
      await fileTransferService.sendFile(file);

      state = TransferState.completed(
        fileName: fileName,
        totalBytes: fileSize,
        duration: DateTime.now().difference(
          (state as TransferStateTransferring).startTime,
        ),
        savedPath: null, // Sender doesn't save locally
      );
    } catch (e) {
      state = TransferState.failed(errorMessage: e.toString());
    }
  }

  /// Handle received file - save using platform-aware saver
  /// Mobile: Saves to Gallery
  /// Desktop: Saves to Downloads/BeamDrop folder
  Future<void> _handleFileReceived(File file) async {
    try {
      final fileName = file.path.split(Platform.pathSeparator).last;
      state = TransferState.verifying(fileName: fileName);

      // Save using platform-aware saver
      final result = await PlatformFileSaver.saveReceivedFile(
        sourceFile: file,
        fileName: fileName,
      );

      if (result.success) {
        state = TransferState.completed(
          fileName: fileName,
          totalBytes: await file.length(),
          duration: const Duration(seconds: 0),
          savedPath: result.path, // Store the saved file path!
        );

        print('✅ File saved successfully!');
        print('   Message: ${result.message}');
        print('   Path: ${result.path}');
      } else {
        throw Exception(result.message);
      }
    } catch (e) {
      state = TransferState.failed(errorMessage: e.toString());
    }
  }

  /// Reset transfer state
  void reset() {
    state = const TransferState.idle();
  }
}

/// Provider for transfer progress percentage
@riverpod
double transferProgress(TransferProgressRef ref) {
  final transferState = ref.watch(transferProvider);
  return transferState.progress;
}

/// Provider for transfer status text
@riverpod
String transferStatusText(TransferStatusTextRef ref) {
  final transferState = ref.watch(transferProvider);
  return transferState.statusText;
}
