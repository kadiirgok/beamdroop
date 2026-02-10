import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/transfer_history_service.dart';

part 'transfer_history_provider.g.dart';

/// Provider for TransferHistoryService instance (EAGER - kept alive)
/// Async provider that waits for initialization before returning
@Riverpod(keepAlive: true)
Future<TransferHistoryService> transferHistoryService(
    TransferHistoryServiceRef ref) async {
  print('🔧 Initializing TransferHistoryService...');
  final service = TransferHistoryService();

  // Wait for initialization to complete
  await service.initialize();
  print('✅ TransferHistoryService initialized');

  // Dispose when provider is disposed
  ref.onDispose(() {
    print('🔴 TransferHistoryService disposed');
    service.dispose();
  });

  return service;
}
