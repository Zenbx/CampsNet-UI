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
  /// Deep navy blue for headers and structural elements
  static const Color primaryDark = Color(0xFF0B1C2D);
  /// Deep teal for secondary actions and statuses
  static const Color secondaryDark = Color(0xFF1FA6A0);
  
  // Backgrounds
  /// Main slate black background
  static const Color backgroundDark = Color(0xFF0E1621);
  /// Elevated dark blue for cards and surfaces
  static const Color surfaceDark = Color(0xFF141F2E);
  /// Higher elevation for modals and menus
  static const Color surfaceElevatedDark = Color(0xFF1A2633);
  
  // Text Colors
  static const Color textPrimaryDark = Color(0xFFE5E7EB); // Off-white
  static const Color textSecondaryDark = Color(0xFF9CA3AF); // Light gray
  static const Color textDisabledDark = Color(0xFF6B7280); // Medium gray
  
  // ============================================
  // LIGHT THEME
  // ============================================
  
  // Primary Colors
  static const Color primaryLight = Color(0xFF0B1C2D); // Unchanged
  static const Color secondaryLight = Color(0xFF0D9488); // Adapted teal
  
  // Backgrounds
  static const Color backgroundLight = Color(0xFFF5F7FA); // Cream off-white
  static const Color surfaceLight = Color(0xFFFFFFFF); // Pure white
  static const Color surfaceElevatedLight = Color(0xFFF9FAFB);
  
  // Text Colors
  static const Color textPrimaryLight = Color(0xFF0B1C2D);
  static const Color textSecondaryLight = Color(0xFF4B5563);
  static const Color textDisabledLight = Color(0xFF9CA3AF);
  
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
