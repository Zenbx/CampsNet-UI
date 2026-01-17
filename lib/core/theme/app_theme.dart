import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import '../constants/app_constants.dart';

/// CampusNet Theme Configuration
/// Implements both Dark (default) and Light themes with the Amber signature identity.
class AppTheme {
  AppTheme._();

  // ============================================
  // DARK THEME (Recommended Default)
  // ============================================
  static ThemeData get darkTheme {
    final textTheme = AppTypography.textTheme(
        AppColors.textPrimaryDark, AppColors.textSecondaryDark);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: textTheme.bodyLarge!.fontFamily,

      // Color Scheme
      colorScheme: const ColorScheme.dark(
        primary: AppColors.amberSignature,
        onPrimary: AppColors.primaryDark,
        secondary: AppColors.secondaryDark,
        onSecondary: AppColors.textPrimaryDark,
        surface: AppColors.surfaceDark,
        onSurface: AppColors.textPrimaryDark,
        background: AppColors.backgroundDark,
        onBackground: AppColors.textPrimaryDark,
        error: AppColors.error,
        onError: AppColors.textPrimaryDark,
      ),

      // Component Themes
      scaffoldBackgroundColor: AppColors.backgroundDark,
      textTheme: textTheme,
      appBarTheme: _appBarTheme(isDark: true, textTheme: textTheme),
      cardTheme: _cardTheme(isDark: true),
      inputDecorationTheme: _inputDecorationTheme(isDark: true),
      elevatedButtonTheme: _elevatedButtonTheme(isDark: true),
      outlinedButtonTheme: _outlinedButtonTheme(isDark: true),
      textButtonTheme: _textButtonTheme(isDark: true),
      floatingActionButtonTheme: _fabTheme(isDark: true),
      dividerTheme: _dividerTheme(isDark: true),
      chipTheme: _chipTheme(isDark: true),
      navigationBarTheme: _navigationBarTheme(isDark: true),
    );
  }

  // ============================================
  // LIGHT THEME
  // ============================================
  static ThemeData get lightTheme {
    final textTheme = AppTypography.textTheme(
        AppColors.textPrimaryLight, AppColors.textSecondaryLight);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: textTheme.bodyLarge!.fontFamily,

      // Color Scheme
      colorScheme: const ColorScheme.light(
        primary: AppColors.amberDark,
        onPrimary: AppColors.surfaceLight,
        secondary: AppColors.secondaryLight,
        onSecondary: AppColors.surfaceLight,
        surface: AppColors.surfaceLight,
        onSurface: AppColors.textPrimaryLight,
        background: AppColors.backgroundLight,
        onBackground: AppColors.textPrimaryLight,
        error: AppColors.error,
        onError: AppColors.surfaceLight,
      ),

      // Component Themes
      scaffoldBackgroundColor: AppColors.backgroundLight,
      textTheme: textTheme,
      appBarTheme: _appBarTheme(isDark: false, textTheme: textTheme),
      cardTheme: _cardTheme(isDark: false),
      inputDecorationTheme: _inputDecorationTheme(isDark: false),
      elevatedButtonTheme: _elevatedButtonTheme(isDark: false),
      outlinedButtonTheme: _outlinedButtonTheme(isDark: false),
      textButtonTheme: _textButtonTheme(isDark: false),
      floatingActionButtonTheme: _fabTheme(isDark: false),
      dividerTheme: _dividerTheme(isDark: false),
      chipTheme: _chipTheme(isDark: false),
      navigationBarTheme: _navigationBarTheme(isDark: false),
    );
  }

  // ============================================
  // Private Component Theme Helpers
  // ============================================

  static AppBarTheme _appBarTheme(
      {required bool isDark, required TextTheme textTheme}) {
    return AppBarTheme(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      elevation: 0,
      scrolledUnderElevation: 0.5, // Subtle elevation on scroll
      shadowColor: isDark
          ? Colors.black.withOpacity(0.3)
          : Colors.black.withOpacity(0.1),
      centerTitle: true,
      systemOverlayStyle:
          isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      iconTheme: IconThemeData(
          color: isDark ? AppColors.amberSignature : AppColors.amberDark,
          size: 26),
      titleTextStyle: textTheme.displaySmall?.copyWith(fontSize: 20),
    );
  }

  static CardThemeData _cardTheme({required bool isDark}) {
    return CardThemeData(
      color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.radiusLG,
        side: BorderSide(
          color: isDark
              ? AppColors.dividerDark.withOpacity(0.1)
              : AppColors.dividerLight.withOpacity(0.5),
          width: 1,
        ),
      ),
      margin: EdgeInsets.zero,
    );
  }

  static InputDecorationTheme _inputDecorationTheme({required bool isDark}) {
    return InputDecorationTheme(
      filled: true,
      fillColor:
          isDark ? AppColors.surfaceElevatedDark : AppColors.surfaceLight,
      hintStyle: TextStyle(
          color: isDark
              ? AppColors.textDisabledDark
              : AppColors.textDisabledLight),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: AppRadius.radiusMD,
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.radiusMD,
        borderSide: BorderSide(
            color: isDark ? AppColors.dividerDark : AppColors.dividerLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.radiusMD,
        borderSide: BorderSide(
            color: isDark ? AppColors.amberSignature : AppColors.primaryLight,
            width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.radiusMD,
        borderSide: const BorderSide(color: AppColors.error),
      ),
    );
  }

  static ElevatedButtonThemeData _elevatedButtonTheme({required bool isDark}) {
    return ElevatedButtonThemeData(
      style: ButtonStyle(
        minimumSize: WidgetStateProperty.all(const Size.fromHeight(52)),
        padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: AppSpacing.xl)),
        shape: WidgetStateProperty.all(
            const RoundedRectangleBorder(borderRadius: AppRadius.radiusMD)),
        textStyle: WidgetStateProperty.all(
            AppTypography.textTheme(Colors.white, Colors.white).labelLarge),
        elevation: WidgetStateProperty.all(0), // Handled by custom decoration
        backgroundColor: WidgetStateProperty.all(
            Colors.transparent), // Handled by custom decoration
        foregroundColor: WidgetStateProperty.all(
            isDark ? AppColors.primaryDark : AppColors.surfaceLight),
        overlayColor: WidgetStateProperty.all(Colors.white.withOpacity(0.1)),
      ),
    );
  }

  static OutlinedButtonThemeData _outlinedButtonTheme({required bool isDark}) {
    final color = isDark ? AppColors.amberSignature : AppColors.amberDark;
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.radiusMD),
        side: BorderSide(color: color, width: 2),
        textStyle: AppTypography.textTheme(color, color).labelLarge,
      ),
    );
  }

  static TextButtonThemeData _textButtonTheme({required bool isDark}) {
    final color = isDark ? AppColors.amberSignature : AppColors.amberDark;
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: color,
        textStyle: AppTypography.textTheme(color, color)
            .labelLarge
            ?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }

  static FloatingActionButtonThemeData _fabTheme({required bool isDark}) {
    return FloatingActionButtonThemeData(
      backgroundColor: isDark ? AppColors.amberSignature : AppColors.amberDark,
      foregroundColor: isDark ? AppColors.primaryDark : AppColors.surfaceLight,
      elevation: 0, // Handled by custom decoration
      shape: const CircleBorder(),
      extendedTextStyle: AppTypography.textTheme(
              isDark ? AppColors.primaryDark : AppColors.surfaceLight,
              Colors.transparent)
          .labelLarge,
    );
  }

  static DividerThemeData _dividerTheme({required bool isDark}) {
    return DividerThemeData(
      color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
      thickness: 1,
      space: 1,
    );
  }

  static ChipThemeData _chipTheme({required bool isDark}) {
    final selectedColor =
        isDark ? AppColors.amberSignature : AppColors.amberDark;
    return ChipThemeData(
      backgroundColor: isDark
          ? AppColors.surfaceElevatedDark
          : AppColors.surfaceElevatedLight,
      selectedColor: selectedColor.withOpacity(0.2),
      checkmarkColor: selectedColor,
      labelStyle: TextStyle(
          color:
              isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          fontWeight: FontWeight.w500),
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.radiusSM),
      side: BorderSide(
          color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
          width: 1.5),
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm),
    );
  }

  static NavigationBarThemeData _navigationBarTheme({required bool isDark}) {
    // Note: The actual navigation bar is custom-built in MainLayout.
    // This is for any potential native usage.
    final color = isDark ? AppColors.amberSignature : AppColors.amberDark;
    final unselectedColor =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    return NavigationBarThemeData(
      backgroundColor: isDark ? AppColors.primaryDark : AppColors.surfaceLight,
      height: 72,
      indicatorColor: Colors.transparent,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected))
          return IconThemeData(color: color, size: 26);
        return IconThemeData(color: unselectedColor, size: 24);
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected))
          return TextStyle(
              fontSize: 12, color: color, fontWeight: FontWeight.w600);
        return TextStyle(fontSize: 12, color: unselectedColor);
      }),
    );
  }
}
