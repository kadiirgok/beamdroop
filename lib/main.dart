import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/transfer_item.dart';
import 'screens/home_screen.dart';
import 'theme/apple_theme.dart';
import 'utils/constants.dart';
import 'providers/peer_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive with manual adapter
  await Hive.initFlutter();
  Hive.registerAdapter(TransferItemAdapter());
  print('✅ Hive initialized with manual adapter');

  // Desktop-specific initialization
  if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
    await windowManager.ensureInitialized();

    const windowOptions = WindowOptions(
      size: Size(900, 700),
      minimumSize: Size(500, 700),
      center: true,
      title: 'BeamDrop v2.0 - Cyberpunk File Transfer',
      titleBarStyle: TitleBarStyle.normal,
    );

    await windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  }

  runApp(
    const ProviderScope(
      child: BeamDropApp(),
    ),
  );
}

class BeamDropApp extends ConsumerStatefulWidget {
  const BeamDropApp({super.key});

  @override
  ConsumerState<BeamDropApp> createState() => _BeamDropAppState();
}

class _BeamDropAppState extends ConsumerState<BeamDropApp> {
  @override
  void initState() {
    super.initState();
    // Initialize FileTransferService immediately on app start
    // This ensures the receiver can process incoming files
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(fileTransferServiceProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: kAppName,
      debugShowCheckedModeBanner: false,
      theme: AppleTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
