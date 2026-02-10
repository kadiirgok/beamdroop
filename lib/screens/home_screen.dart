import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'beam_screen.dart';
import 'inbox_screen.dart';
import '../theme/apple_theme.dart';

/// Clean iOS-Style Home Screen
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    BeamScreen(),
    InboxScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: AppleTheme.white.withValues(alpha: 0.85),
              border: const Border(
                top: BorderSide(
                  color: AppleTheme.lightGrey,
                  width: 0.5,
                ),
              ),
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                height: 50,
                child: BottomNavigationBar(
                  currentIndex: _selectedIndex,
                  onTap: _onItemTapped,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  selectedItemColor: AppleTheme.appleBlue,
                  unselectedItemColor: AppleTheme.darkGrey,
                  type: BottomNavigationBarType.fixed,
                  selectedFontSize: 10,
                  unselectedFontSize: 10,
                  iconSize: 24,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.bolt),
                      label: 'Beam',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.folder_outlined),
                      label: 'Received',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
