import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_dimens.dart';
import 'admin_dashboard_screen.dart';

/// Pastor-only sign-in. Credentials are unique to the administrator and are
/// NOT persisted — the password must be re-entered each launch.
class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure = true;
  String? _error;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _login() {
    final ok = AppState.instance
        .loginAdmin(_emailCtrl.text, _passwordCtrl.text);
    if (!ok) {
      setState(() => _error = 'Invalid admin credentials');
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Insets.xxxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.all(Insets.lg),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.shield_outlined,
                      color: AppColors.accent, size: 36),
                ),
              ),
              const SizedBox(height: Insets.xl),
              Text('ADMINISTRATOR',
                  textAlign: TextAlign.center,
                  style: AppText.eyebrow.copyWith(color: AppColors.accent)),
              const SizedBox(height: Insets.sm),
              Text('Pastor sign-in',
                  textAlign: TextAlign.center,
                  style: AppText.displayLg.copyWith(color: Colors.white)),
              const SizedBox(height: Insets.sm),
              Text(
                'Restricted access. Enter your administrator credentials.',
                textAlign: TextAlign.center,
                style: AppText.bodyMd
                    .copyWith(color: Colors.white.withValues(alpha: 0.8)),
              ),
              const SizedBox(height: Insets.xxxl),
              Text('Email', style: AppText.bodySmStrong.copyWith(color: Colors.white)),
              const SizedBox(height: Insets.sm),
              TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                onChanged: (_) => _clearError(),
                decoration: const InputDecoration(hintText: 'pastor@...'),
              ),
              const SizedBox(height: Insets.xl),
              Text('Password',
                  style: AppText.bodySmStrong.copyWith(color: Colors.white)),
              const SizedBox(height: Insets.sm),
              TextField(
                controller: _passwordCtrl,
                obscureText: _obscure,
                onChanged: (_) => _clearError(),
                onSubmitted: (_) => _login(),
                decoration: InputDecoration(
                  hintText: 'Enter password',
                  suffixIcon: IconButton(
                    icon: Icon(_obscure
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: Insets.md),
                Row(
                  children: [
                    const Icon(Icons.error_outline,
                        size: 18, color: AppColors.error),
                    const SizedBox(width: Insets.sm),
                    Text(_error!,
                        style: AppText.bodySm.copyWith(color: AppColors.error)),
                  ],
                ),
              ],
              const SizedBox(height: Insets.xxxl),
              ElevatedButton(
                onPressed: _login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.ink,
                ),
                child: const Text('Log in'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _clearError() {
    if (_error != null) setState(() => _error = null);
  }
}
