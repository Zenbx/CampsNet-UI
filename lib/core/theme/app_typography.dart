import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// CampusNet Typography System
/// Defines the font families and text styles for the app according to the design system.
/// - Headings: Poppins (Bold, SemiBold, Medium)
/// - Body Text: Inter (Regular, Medium)
/// - Data/Numbers: JetBrains Mono (for stats, badges)
class AppTypography {
  AppTypography._();

  // Recommended font families from the design system
  static final String _headingFont = GoogleFonts.poppins().fontFamily!;
  static final String _bodyFont = GoogleFonts.inter().fontFamily!;
  static final String _monoFont = GoogleFonts.jetBrainsMono().fontFamily!;

  /// Generates the complete TextTheme for the application.
  /// This TextTheme should be applied to the ThemeData.
  static TextTheme textTheme(Color textColor, Color secondaryTextColor) {
    return TextTheme(
      // H1: Screen Titles
      displayLarge: TextStyle(fontFamily: _headingFont, fontSize: 28, fontWeight: FontWeight.bold, color: textColor),
      
      // H2: Major Sections
      displayMedium: TextStyle(fontFamily: _headingFont, fontSize: 24, fontWeight: FontWeight.w600, color: textColor),
      
      // H3: Sub-sections
      displaySmall: TextStyle(fontFamily: _headingFont, fontSize: 20, fontWeight: FontWeight.w600, color: textColor),

      // Alternative Headlines
      headlineLarge: TextStyle(fontFamily: _headingFont, fontSize: 28, fontWeight: FontWeight.bold, color: textColor),
      headlineMedium: TextStyle(fontFamily: _headingFont, fontSize: 24, fontWeight: FontWeight.w600, color: textColor),
      headlineSmall: TextStyle(fontFamily: _headingFont, fontSize: 20, fontWeight: FontWeight.w600, color: textColor),

      // Title styles (e.g., for cards)
      titleLarge: TextStyle(fontFamily: _headingFont, fontSize: 18, fontWeight: FontWeight.w600, color: textColor),
      titleMedium: TextStyle(fontFamily: _bodyFont, fontSize: 16, fontWeight: FontWeight.w500, color: textColor),
      titleSmall: TextStyle(fontFamily: _bodyFont, fontSize: 14, fontWeight: FontWeight.w500, color: textColor),

      // Body Large: Main text
      bodyLarge: TextStyle(fontFamily: _bodyFont, fontSize: 16, fontWeight: FontWeight.w400, color: textColor, height: 1.5),
      
      // Body: Current text
      bodyMedium: TextStyle(fontFamily: _bodyFont, fontSize: 14, fontWeight: FontWeight.w400, color: secondaryTextColor, height: 1.5),
      
      // Caption: Metadata, timestamps
      bodySmall: TextStyle(fontFamily: _bodyFont, fontSize: 12, fontWeight: FontWeight.w400, color: secondaryTextColor, height: 1.4),

      // Button Text
      labelLarge: TextStyle(fontFamily: _bodyFont, fontSize: 16, fontWeight: FontWeight.w500, color: textColor, letterSpacing: 0.2),
      
      // Other labels (e.g., in forms)
      labelMedium: TextStyle(fontFamily: _bodyFont, fontSize: 14, fontWeight: FontWeight.w400, color: secondaryTextColor),
      
      // Smallest labels
      labelSmall: TextStyle(fontFamily: _bodyFont, fontSize: 12, fontWeight: FontWeight.w400, color: secondaryTextColor),
    );
  }

  /// Specific text style for badges using the mono font.
  static TextStyle badge(Color color) => TextStyle(
    fontFamily: _monoFont,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: color,
  );
}
