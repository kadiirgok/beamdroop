import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

/// Apple-Style Clean Design System - Invisible Design
class AppleTheme {
  // Apple Color Palette
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF2F2F7);
  static const Color lightGrey = Color(0xFFE5E5EA);
  static const Color grey = Color(0xFFC7C7CC);
  static const Color darkGrey = Color(0xFF8E8E93);
  static const Color black = Color(0xFF000000);
  static const Color appleBlue = Color(0xFF007AFF);
  static const Color systemRed = Color(0xFFFF3B30);
  static const Color systemGreen = Color(0xFF34C759);

  /// Main Theme Data - Clean iOS Style
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: offWhite,
      colorScheme: const ColorScheme.light(
        primary: appleBlue,
        secondary: appleBlue,
        surface: white,
        error: systemRed,
        onPrimary: white,
        onSecondary: white,
        onSurface: black,
        onError: white,
      ),

      // San Francisco style typography
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.bold,
          color: black,
          letterSpacing: 0.37,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: black,
          letterSpacing: 0.36,
        ),
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: black,
          letterSpacing: 0.35,
        ),
        titleMedium: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: black,
          letterSpacing: -0.41,
        ),
        bodyLarge: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w400,
          color: black,
          letterSpacing: -0.41,
        ),
        bodyMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: darkGrey,
          letterSpacing: -0.24,
        ),
        bodySmall: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: darkGrey,
          letterSpacing: -0.08,
        ),
        labelLarge: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: white,
          letterSpacing: -0.41,
        ),
      ),

      // Card Theme - Clean white cards
      cardTheme: CardTheme(
        color: white,
        elevation: 0,
        shadowColor: Colors.black.withValues(alpha: 0.05),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      // App Bar Theme - iOS Large Title
      appBarTheme: const AppBarTheme(
        backgroundColor: offWhite,
        foregroundColor: black,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.bold,
          color: black,
          letterSpacing: 0.37,
        ),
      ),

      // Bottom Navigation Bar - iOS Style
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: white,
        selectedItemColor: appleBlue,
        unselectedItemColor: darkGrey,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
        unselectedLabelStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
      ),

      // Elevated Button - iOS Primary Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: appleBlue,
          foregroundColor: white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.41,
          ),
        ),
      ),

      // Input Decoration - iOS Text Field
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightGrey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: appleBlue, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        labelStyle: const TextStyle(color: darkGrey, fontSize: 15),
        hintStyle: const TextStyle(color: darkGrey, fontSize: 15),
      ),

      // Icon Theme
      iconTheme: const IconThemeData(
        color: appleBlue,
        size: 22,
      ),

      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: lightGrey,
        thickness: 0.5,
        space: 0,
      ),
    );
  }

  /// iOS-style List Tile
  static BoxDecoration listTileDecoration = BoxDecoration(
    color: white,
    border: Border(
      bottom: BorderSide(
        color: lightGrey.withValues(alpha: 0.5),
        width: 0.5,
      ),
    ),
  );

  /// iOS-style Card/Section
  static BoxDecoration cardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.05),
        blurRadius: 10,
        offset: const Offset(0, 2),
      ),
    ],
  );

  /// iOS-style Button
  static BoxDecoration buttonDecoration = BoxDecoration(
    color: appleBlue,
    borderRadius: BorderRadius.circular(12),
  );

  /// File type colors (subtle, not flashy)
  static Color getFileTypeColor(String extension) {
    switch (extension.toLowerCase()) {
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
      case 'webp':
        return const Color(0xFF5856D6); // Purple
      case 'mp4':
      case 'mov':
      case 'avi':
      case 'mkv':
        return appleBlue; // Blue
      case 'mp3':
      case 'wav':
      case 'flac':
        return const Color(0xFFFF2D55); // Pink/Red
      case 'pdf':
        return systemRed; // Red
      case 'zip':
      case 'rar':
      case '7z':
        return const Color(0xFFFF9500); // Orange
      default:
        return grey; // Default grey
    }
  }

  /// Get file icon
  static IconData getFileIcon(String extension) {
    switch (extension.toLowerCase()) {
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
      case 'webp':
        return Icons.image;
      case 'mp4':
      case 'mov':
      case 'avi':
      case 'mkv':
        return Icons.play_circle_outline;
      case 'mp3':
      case 'wav':
      case 'flac':
        return Icons.music_note;
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'zip':
      case 'rar':
      case '7z':
        return Icons.folder_zip;
      case 'apk':
        return Icons.android;
      default:
        return Icons.insert_drive_file;
    }
  }
}

/// iOS-style File Icon Container
class FileIconContainer extends StatelessWidget {
  final String fileName;
  final double size;

  const FileIconContainer({
    super.key,
    required this.fileName,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    final extension = fileName.split('.').last;
    final color = AppleTheme.getFileTypeColor(extension);
    final icon = AppleTheme.getFileIcon(extension);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(size * 0.2),
      ),
      child: Icon(
        icon,
        size: size * 0.5,
        color: color,
      ),
    );
  }
}
