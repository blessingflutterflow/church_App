import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_dimens.dart';
import '../widgets/wdf_badge.dart';
import 'sign_in_screen.dart';
import 'admin/admin_login_screen.dart';

/// Entry choice (like the Chmeetings login): continue as a church Member, or
/// sign in as the Church Administrator (pastor) with unique credentials.
class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Insets.xxxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: Insets.lg),
              Center(
                child: Image.asset('assets/images/arch_logo.png',
                    width: 96, filterQuality: FilterQuality.high),
              ),
              const SizedBox(height: Insets.xxl),
              Text('WELCOME',
                  textAlign: TextAlign.center,
                  style: AppText.eyebrow.copyWith(color: AppColors.accent)),
              const SizedBox(height: Insets.sm),
              Text('Arch of God Ministries',
                  textAlign: TextAlign.center,
                  style: AppText.displayLg.copyWith(color: Colors.white)),
              const SizedBox(height: Insets.sm),
              Text(
                'Select the option that best describes you.',
                textAlign: TextAlign.center,
                style: AppText.bodyMd
                    .copyWith(color: Colors.white.withValues(alpha: 0.8)),
              ),
              const SizedBox(height: Insets.xxxl),
              _roleCard(
                context,
                icon: Icons.groups_outlined,
                title: 'I am a Member',
                subtitle:
                    'Access groceries, finance, salon and courses at your church.',
                cta: 'Continue as Member',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SignInScreen()),
                ),
              ),
              const SizedBox(height: Insets.lg),
              _roleCard(
                context,
                icon: Icons.shield_outlined,
                title: 'I am a Church Administrator',
                subtitle:
                    'Pastor access — manage members and activity. Sign-in required.',
                cta: 'Administrator Sign-in',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AdminLoginScreen()),
                ),
              ),
              const SizedBox(height: Insets.xxxl),
              const Center(child: WdfBadge(onDark: true)),
              const SizedBox(height: Insets.lg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String cta,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.canvas,
        borderRadius: Corners.rMd,
      ),
      padding: const EdgeInsets.all(Insets.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(Insets.md),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(Corners.full),
                ),
                child: Icon(icon, color: AppColors.primary, size: 22),
              ),
              const SizedBox(width: Insets.lg),
              Expanded(
                child: Text(title, style: AppText.displaySm),
              ),
            ],
          ),
          const SizedBox(height: Insets.md),
          Text(subtitle, style: AppText.bodySm),
          const SizedBox(height: Insets.lg),
          OutlinedButton(onPressed: onTap, child: Text(cta)),
        ],
      ),
    );
  }
}
