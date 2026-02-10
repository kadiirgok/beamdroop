import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Deep Space Glass Design System - Dribbble-Award-Winning UI
class DeepSpaceTheme {
  // Deep Space Gradient Colors
  static const Color deepVoid = Color(0xFF0f0c29);
  static const Color deepPurple = Color(0xFF302b63);
  static const Color electricCyan = Color(0xFF24d6d6);
  static const Color neonPink = Color(0xFFf857a6);
  static const Color cosmicBlue = Color(0xFF667eea);
  static const Color starWhite = Color(0xFFFFFFFF);
  static const Color glassWhite = Color(0x1AFFFFFF);
  static const Color glassWhiteBorder = Color(0x33FFFFFF);

  /// Main background gradient
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [deepVoid, deepPurple, Color(0xFF24243e)],
  );

  /// Accent gradient (Cyan to Pink)
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [electricCyan, neonPink],
  );

  /// Cosmic gradient (Purple to Blue)
  static const LinearGradient cosmicGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF667eea), Color(0xFF764ba2)],
  );

  /// Glass container decoration
  static BoxDecoration glassDecoration({
    double borderRadius = 20,
    Color? borderColor,
  }) {
    return BoxDecoration(
      color: glassWhite,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: borderColor ?? glassWhiteBorder,
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.1),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }

  /// Glowing button decoration
  static BoxDecoration glowingButtonDecoration({
    required Gradient gradient,
    double borderRadius = 16,
  }) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: [
        BoxShadow(
          color: electricCyan.withValues(alpha: 0.5),
          blurRadius: 20,
          spreadRadius: 2,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: neonPink.withValues(alpha: 0.3),
          blurRadius: 30,
          spreadRadius: 5,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  /// Main Theme Data
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: deepVoid,

      // Text Theme with Google Fonts Outfit
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.outfit(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: starWhite,
          letterSpacing: -0.5,
        ),
        displayMedium: GoogleFonts.outfit(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: starWhite,
        ),
        titleLarge: GoogleFonts.outfit(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: starWhite,
        ),
        titleMedium: GoogleFonts.outfit(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: starWhite,
        ),
        bodyLarge: GoogleFonts.dmSans(
          fontSize: 16,
          color: starWhite.withValues(alpha: 0.9),
        ),
        bodyMedium: GoogleFonts.dmSans(
          fontSize: 14,
          color: starWhite.withValues(alpha: 0.7),
        ),
        bodySmall: GoogleFonts.dmSans(
          fontSize: 12,
          color: starWhite.withValues(alpha: 0.5),
        ),
        labelLarge: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: starWhite,
        ),
      ),

      // Color Scheme
      colorScheme: ColorScheme.dark(
        primary: electricCyan,
        secondary: neonPink,
        surface: deepPurple,
        onPrimary: deepVoid,
        onSecondary: starWhite,
        onSurface: starWhite,
      ),

      // Bottom Navigation Bar
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: electricCyan,
        unselectedItemColor: starWhite.withValues(alpha: 0.5),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: glassWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: electricCyan, width: 2),
        ),
        labelStyle: GoogleFonts.dmSans(color: starWhite.withValues(alpha: 0.7)),
        hintStyle: GoogleFonts.dmSans(color: starWhite.withValues(alpha: 0.5)),
      ),

      // Icon Theme
      iconTheme: const IconThemeData(
        color: electricCyan,
        size: 24,
      ),
    );
  }
}

/// Glass Container Widget with BackdropFilter
class GlassContainer extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;

  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 20,
    this.borderColor,
    this.padding,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: width,
          height: height,
          padding: padding ?? const EdgeInsets.all(20),
          decoration: DeepSpaceTheme.glassDecoration(
            borderRadius: borderRadius,
            borderColor: borderColor,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Pulsing Ripple Animation Widget
class PulsingRipple extends StatefulWidget {
  final Color color;
  final double size;

  const PulsingRipple({
    super.key,
    required this.color,
    this.size = 200,
  });

  @override
  State<PulsingRipple> createState() => _PulsingRippleState();
}

class _PulsingRippleState extends State<PulsingRipple>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: false);

    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Outer ripple
            Container(
              width: widget.size * _animation.value,
              height: widget.size * _animation.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: widget.color.withValues(alpha: 1.0 - _animation.value),
                  width: 2,
                ),
              ),
            ),
            // Middle ripple
            Container(
              width: widget.size * 0.7 * _animation.value,
              height: widget.size * 0.7 * _animation.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: widget.color.withValues(alpha: 1.0 - _animation.value),
                  width: 2,
                ),
              ),
            ),
            // Inner core
            Container(
              width: widget.size * 0.4,
              height: widget.size * 0.4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    widget.color.withValues(alpha: 0.8),
                    widget.color.withValues(alpha: 0.2),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withValues(alpha: 0.5),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: const Icon(
                Icons.bolt,
                size: 48,
                color: Colors.white,
              ),
            ),
          ],
        );
      },
    );
  }
}
