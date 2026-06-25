import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Typography roles from the Webflow design system.
///
/// Weight ceiling is 600 (the brand never uses 700+). Negative tracking at
/// display sizes. Uses the platform default sans for offline-safe rendering;
/// swap in Inter later by setting [fontFamily].
class AppText {
  AppText._();

  static const String? fontFamily = null; // Inter substitute can drop in here.

  static const TextStyle displayXxl = TextStyle(
    fontFamily: fontFamily,
    fontSize: 40, // scaled down from 80px for mobile
    height: 1.04,
    letterSpacing: -0.8,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static const TextStyle displayXl = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    height: 1.04,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static const TextStyle displayLg = TextStyle(
    fontFamily: fontFamily,
    fontSize: 26,
    height: 1.08,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static const TextStyle displayMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    height: 1.2,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static const TextStyle displaySm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    height: 1.3,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// UPPERCASE eyebrow tag above sections. 1.5px positive tracking.
  static const TextStyle eyebrow = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    height: 1.3,
    letterSpacing: 1.5,
    fontWeight: FontWeight.w500,
    color: AppColors.mute,
  );

  static const TextStyle bodyLg = TextStyle(
    fontFamily: fontFamily,
    fontSize: 17,
    height: 1.5,
    letterSpacing: -0.2,
    fontWeight: FontWeight.w400,
    color: AppColors.body,
  );

  static const TextStyle bodyMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    height: 1.5,
    letterSpacing: -0.16,
    fontWeight: FontWeight.w400,
    color: AppColors.body,
  );

  static const TextStyle bodyMdStrong = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    height: 1.5,
    letterSpacing: -0.16,
    fontWeight: FontWeight.w500,
    color: AppColors.inkStrong,
  );

  static const TextStyle bodySm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    height: 1.45,
    fontWeight: FontWeight.w400,
    color: AppColors.bodyMid,
  );

  static const TextStyle bodySmStrong = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    height: 1.45,
    fontWeight: FontWeight.w500,
    color: AppColors.inkStrong,
  );

  /// Badge labels — the brand's signature 550-ish weight.
  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 1.2,
    fontWeight: FontWeight.w500,
    color: AppColors.bodyMid,
  );

  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 1.2,
    letterSpacing: -0.16,
    fontWeight: FontWeight.w500,
  );
}
