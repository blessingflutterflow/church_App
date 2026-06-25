import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_dimens.dart';

/// "Empowered by WDF" partner mark — appears on the splash, sign-in and dashboard.
class WdfBadge extends StatelessWidget {
  final bool compact;

  /// When the badge sits on a dark/blue surface, use light text.
  final bool onDark;
  const WdfBadge({super.key, this.compact = false, this.onDark = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'EMPOWERED BY',
          style: AppText.eyebrow.copyWith(
            fontSize: compact ? 10 : 11,
            letterSpacing: 1.4,
            color: onDark ? Colors.white.withValues(alpha: 0.85) : AppColors.mute,
          ),
        ),
        const SizedBox(width: Insets.sm),
        Image.asset(
          'assets/images/wdf_logo.png',
          height: compact ? 18 : 24,
          filterQuality: FilterQuality.high,
        ),
      ],
    );
  }
}
