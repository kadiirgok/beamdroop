// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'peer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$peerServiceHash() => r'0bfa69b99569d2c39d6d66ff723707f5879ee715';

/// Provider for PeerService instance
///
/// Copied from [peerService].
@ProviderFor(peerService)
final peerServiceProvider = AutoDisposeProvider<PeerService>.internal(
  peerService,
  name: r'peerServiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$peerServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PeerServiceRef = AutoDisposeProviderRef<PeerService>;
String _$fileTransferServiceHash() =>
    r'3f64d814512342709b531f5894a55e7befe7d194';

/// Provider for FileTransferService instance (EAGER - initialized on app start)
///
/// Copied from [fileTransferService].
@ProviderFor(fileTransferService)
final fileTransferServiceProvider =
    FutureProvider<FileTransferService>.internal(
  fileTransferService,
  name: r'fileTransferServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$fileTransferServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FileTransferServiceRef = FutureProviderRef<FileTransferService>;
String _$myConnectionCodeHash() => r'5668eb632389727fb12553f057278e72ddccf201';

/// Provider to get my six-digit connection code
///
/// Copied from [myConnectionCode].
@ProviderFor(myConnectionCode)
final myConnectionCodeProvider = AutoDisposeProvider<String?>.internal(
  myConnectionCode,
  name: r'myConnectionCodeProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$myConnectionCodeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MyConnectionCodeRef = AutoDisposeProviderRef<String?>;
String _$isConnectedHash() => r'a5df09a6b4ad6fea757795b690cb816aaf4e82e8';

/// Provider to check if connected
///
/// Copied from [isConnected].
@ProviderFor(isConnected)
final isConnectedProvider = AutoDisposeProvider<bool>.internal(
  isConnected,
  name: r'isConnectedProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$isConnectedHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IsConnectedRef = AutoDisposeProviderRef<bool>;
String _$peerConnectionHash() => r'6d5a1e9f452e5c95ae14a6bf19b314fc39e82953';

/// Provider for connection state
///
/// Copied from [PeerConnection].
@ProviderFor(PeerConnection)
final peerConnectionProvider =
    AutoDisposeNotifierProvider<PeerConnection, ConnectionState>.internal(
  PeerConnection.new,
  name: r'peerConnectionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$peerConnectionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PeerConnection = AutoDisposeNotifier<ConnectionState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
