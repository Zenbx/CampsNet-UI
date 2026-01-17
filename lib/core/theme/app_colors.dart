import 'package:flutter/material.dart';

/// CampusNet Color Palette - Signature Amber Identity
/// The Amber (#E6A23C) is the DNA of CampusNet and must be omnipresent
class AppColors {
  AppColors._();

  // ============================================
  // SIGNATURE COLOR - THE HEART OF CAMPUSNET
  // ============================================
  /// Primary Amber - This is CampusNet's signature color
  /// Use on: ALL primary buttons, badges, active states, FAB, highlights
  static const Color amberSignature = Color(0xFFE6A23C);

  /// Darker Amber for contrast on light theme
  static const Color amberDark = Color(0xFFD97706);

  // ============================================
  // DARK THEME (Recommended Default)
  // ============================================

  // Primary Colors
  /// Deep navy blue for headers and structural elements - Kept for identity but made darker
  static const Color primaryDark = Color(0xFF0F172A);

  /// Deep teal for secondary actions and statuses
  static const Color secondaryDark = Color(0xFF0D9488);

  // Backgrounds
  /// Pure dark for modern feel (Slate 950)
  static const Color backgroundDark = Color(0xFF020617);

  /// Slightly lighter for cards (Slate 900)
  static const Color surfaceDark = Color(0xFF0F172A);

  /// Modals and floating elements (Slate 800)
  static const Color surfaceElevatedDark = Color(0xFF1E293B);

  // Text Colors
  static const Color textPrimaryDark = Color(0xFFF8FAFC); // Slate 50
  static const Color textSecondaryDark = Color(0xFF94A3B8); // Slate 400
  static const Color textDisabledDark = Color(0xFF64748B); // Slate 500

  // ============================================
  // LIGHT THEME
  // ============================================

  // Primary Colors
  static const Color primaryLight = Color(0xFF0F172A); // Slate 900
  static const Color secondaryLight = Color(0xFF0D9488); // Teal 600

  // Backgrounds
  static const Color backgroundLight = Color(0xFFFFFFFF); // Pure white
  static const Color surfaceLight = Color(0xFFF8FAFC); // Slate 50 for cards
  static const Color surfaceElevatedLight =
      Color(0xFFEFF6FF); // Very light tint

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF0F172A); // Slate 900
  static const Color textSecondaryLight = Color(0xFF64748B); // Slate 500
  static const Color textDisabledLight = Color(0xFF94A3B8); // Slate 400

  // ============================================
  // STATUS & FEEDBACK (Theme-independent)
  // ============================================
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);

  // ============================================
  // SEMANTIC COLORS
  // ============================================

  // Message Bubbles
  static const Color messageSentBubble = amberSignature;
  static const Color messageReceivedBubbleDark = surfaceElevatedDark;
  static const Color messageReceivedBubbleLight = Color(0xFFF3F4F6);

  // Dividers
  static final Color dividerDark = amberSignature.withOpacity(0.15);
  static final Color dividerLight = primaryLight.withOpacity(0.1);

  static Color? get onlineStatus => null;
}
