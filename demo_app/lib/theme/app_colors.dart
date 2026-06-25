import 'package:flutter/material.dart';

/// Arch of God Ministries brand palette layered over the Webflow design system.
///
/// The Webflow system's near-black primary is replaced by the logo's royal
/// blue; gold is the brand accent. The five chromatic accents are retained for
/// the pillar category cards.
class AppColors {
  AppColors._();

  // ---- Arch of God brand (primary conversion colours) ----
  /// Primary CTA / headings / wordmark — royal blue from the Ark logo.
  static const Color primary = Color(0xFF1B3A8F);
  static const Color primaryDark = Color(0xFF142C6E);
  static const Color onPrimary = Color(0xFFFFFFFF);

  /// Gold accent (from the logo's cross and banner).
  static const Color accent = Color(0xFFE8B016);
  static const Color accentDark = Color(0xFFC9960B);

  // ---- Surface ----
  static const Color canvas = Color(0xFFFFFFFF);
  static const Color canvasSoft = Color(0xFFF6F8F6);
  static const Color hairline = Color(0xFFD8D8D8);

  /// Deep royal-blue app background (matches the Arch of God website theme).
  static const Color background = Color(0xFF0E2A6B);
  static const Color backgroundSoft = Color(0xFF14357F);

  // ---- Text (Webflow ink scale) ----
  static const Color ink = Color(0xFF080808);
  static const Color inkStrong = Color(0xFF222222);
  static const Color body = Color(0xFF363636);
  static const Color bodyMid = Color(0xFF5A5A5A);
  static const Color mute = Color(0xFF898989);
  static const Color muteSoft = Color(0xFFABABAB);

  // ---- Pillar / category accents (full-fill cards) ----
  static const Color pillarGrocery = Color(0xFF00B33C); // green
  static const Color pillarFinance = Color(0xFF3B89FF); // blue
  static const Color pillarSalon = Color(0xFFED52CB); // pink
  static const Color pillarCourses = Color(0xFF7A3DFF); // purple

  // ---- Semantic ----
  static const Color info = Color(0xFF146EF5);
  static const Color success = Color(0xFF00A82D);
  static const Color warning = Color(0xFFFFAE13);
  static const Color error = Color(0xFFEE1D36);

  // ---- WDF partner mark ----
  static const Color wdfRed = Color(0xFFC8102E);
  static const Color wdfInk = Color(0xFF111111);
}
