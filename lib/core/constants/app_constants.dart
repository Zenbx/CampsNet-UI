import 'package:flutter/material.dart';

/// Spacing System - All spacing must be multiples of 4px
class AppSpacing {
  AppSpacing._();

  static const double xs = 4.0;   // Minimal spacing between related elements
  static const double sm = 8.0;   // Small component internal spacing
  static const double md = 16.0;  // Standard spacing between sections
  static const double lg = 24.0;  // Spacing between major groups
  static const double xl = 32.0;  // Strong separation
  static const double xxl = 48.0; // Top of screens spacing

  // Common edge insets
  static const EdgeInsets paddingXS = EdgeInsets.all(xs);
  static const EdgeInsets paddingSM = EdgeInsets.all(sm);
  static const EdgeInsets paddingMD = EdgeInsets.all(md);
  static const EdgeInsets paddingLG = EdgeInsets.all(lg);
  static const EdgeInsets paddingXL = EdgeInsets.all(xl);

  static const EdgeInsets horizontalMD = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets verticalMD = EdgeInsets.symmetric(vertical: md);
  static const EdgeInsets horizontalLG = EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets verticalLG = EdgeInsets.symmetric(vertical: lg);
}

/// Border Radius System
class AppRadius {
  AppRadius._();

  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double full = 999.0;

  static BorderRadius circular(double radius) => BorderRadius.circular(radius);
  
  static const BorderRadius radiusSM = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius radiusMD = BorderRadius.all(Radius.circular(md));
  static const BorderRadius radiusLG = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius radiusXL = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius radiusFull = BorderRadius.all(Radius.circular(full));
}

/// Elevation / Shadow System
class AppShadows {
  AppShadows._();

  // Level 0 - Flat
  static const List<BoxShadow> none = [];

  // Level 1 - Cards
  static List<BoxShadow> level1(bool isDark) => [
        BoxShadow(
          color: isDark 
              ? Colors.black.withOpacity(0.4) 
              : const Color.fromRGBO(11, 28, 45, 0.08),
          blurRadius: isDark ? 8 : 12,
          offset: const Offset(0, 2),
        ),
      ];

  // Level 2 - Buttons, Modals
  static List<BoxShadow> level2(bool isDark) => [
        BoxShadow(
          color: Colors.black.withOpacity(isDark ? 0.5 : 0.12),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ];

  // Level 3 - FAB, Floating elements
  static List<BoxShadow> level3(bool isDark) => [
        BoxShadow(
          color: Colors.black.withOpacity(isDark ? 0.6 : 0.16),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];
}

/// Animation Durations
class AppDurations {
  AppDurations._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 350);
}

/// Animation Curves
class AppCurves {
  AppCurves._();

  static const Curve standard = Curves.easeInOut;
  static const Curve emphasized = Curves.easeOutCubic;
  static const Curve decelerate = Curves.easeOut;
  static const Curve accelerate = Curves.easeIn;
}
