// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$transferProgressHash() => r'4fea636334d27656eae57e1981a87eeeac64016d';

/// Provider for transfer progress percentage
///
/// Copied from [transferProgress].
@ProviderFor(transferProgress)
final transferProgressProvider = AutoDisposeProvider<double>.internal(
  transferProgress,
  name: r'transferProgressProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$transferProgressHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TransferProgressRef = AutoDisposeProviderRef<double>;
String _$transferStatusTextHash() =>
    r'23eb6f76e643b0156b36a79647c54b1b10a67215';

/// Provider for transfer status text
///
/// Copied from [transferStatusText].
@ProviderFor(transferStatusText)
final transferStatusTextProvider = AutoDisposeProvider<String>.internal(
  transferStatusText,
  name: r'transferStatusTextProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$transferStatusTextHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TransferStatusTextRef = AutoDisposeProviderRef<String>;
String _$transferHash() => r'cd30c54d40e355cd68d8c0b50c20a9a1d50f476a';

/// Provider for current transfer state
///
/// Copied from [Transfer].
@ProviderFor(Transfer)
final transferProvider =
    AutoDisposeNotifierProvider<Transfer, TransferState>.internal(
  Transfer.new,
  name: r'transferProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$transferHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Transfer = AutoDisposeNotifier<TransferState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
