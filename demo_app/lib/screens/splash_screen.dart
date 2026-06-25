import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_dimens.dart';
import 'role_select_screen.dart';
import 'home_screen.dart';

/// Two-beat launch sequence:
///   Beat 1 — Arch of God Ministries church identity (logo + name).
///   Beat 2 — full-screen "POWERED BY WDF" partner reveal.
/// Then routes to the dashboard (if already signed in) or the Sign-In screen.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int _beat = 0; // 0 = ACPN, 1 = WDF powered-by

  @override
  void initState() {
    super.initState();
    // Beat 1 → Beat 2
    Future.delayed(const Duration(milliseconds: 1700), () {
      if (!mounted) return;
      setState(() => _beat = 1);
    });
    // Beat 2 → dashboard if already signed in, otherwise the sign-in screen.
    Future.delayed(const Duration(milliseconds: 3500), () {
      if (!mounted) return;
      final next = AppState.instance.isSignedIn
          ? const HomeScreen()
          : const RoleSelectScreen();
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 450),
          pageBuilder: (context, animation, secondary) => next,
          transitionsBuilder: (context, animation, secondary, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _beat == 0 ? AppColors.canvas : AppColors.wdfRed,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: _beat == 0 ? _acpnBeat() : _wdfBeat(),
      ),
    );
  }

  // --- Beat 1: Arch of God Ministries ---
  Widget _acpnBeat() {
    return SizedBox(
      key: const ValueKey('brand'),
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(Insets.xxxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(flex: 3),
            Image.asset('assets/images/arch_logo.png',
                width: 210, filterQuality: FilterQuality.high),
            const SizedBox(height: Insets.xxl),
            Text(
              'Arch of God Ministries',
              textAlign: TextAlign.center,
              style: AppText.displaySm.copyWith(color: AppColors.primaryDark),
            ),
            const SizedBox(height: Insets.sm),
            Text('Community Development Platform',
                textAlign: TextAlign.center,
                style: AppText.bodySm.copyWith(color: AppColors.bodyMid)),
            const Spacer(flex: 4),
          ],
        ),
      ),
    );
  }

  // --- Beat 2: EMPOWERED BY WDF (full screen, red canvas) ---
  Widget _wdfBeat() {
    return SizedBox(
      key: const ValueKey('wdf'),
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(Insets.xxxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(flex: 3),
            Text(
              'EMPOWERED BY',
              textAlign: TextAlign.center,
              style: AppText.eyebrow.copyWith(
                color: Colors.white.withValues(alpha: 0.85),
                letterSpacing: 2.4,
              ),
            ),
            const SizedBox(height: Insets.xxl),
          // White plate so the red/black WDF logo reads on the green canvas.
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: Insets.xxxl, vertical: Insets.xxl),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: Corners.rMd,
              boxShadow: Shadows.layeredStrong,
            ),
            child: Image.asset('assets/images/wdf_logo.png',
                width: 200, filterQuality: FilterQuality.high),
          ),
          const SizedBox(height: Insets.xxl),
          Text(
            'World Development Fund',
            style: AppText.bodyMdStrong.copyWith(color: Colors.white),
          ),
          const SizedBox(height: Insets.xs),
          Text(
            'Church Economic Development Ecosystem',
            style: AppText.bodySm.copyWith(
                color: Colors.white.withValues(alpha: 0.85)),
          ),
          const Spacer(flex: 4),
          ],
        ),
      ),
    );
  }
}
