import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_dimens.dart';
import '../widgets/wdf_badge.dart';
import 'home_screen.dart';

/// Membership sign-in — the foundation of the demo. A member identifies
/// themselves against their church (Arch of God Ministries). Later this becomes
/// real authentication + a member database the church can track.
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _continue() {
    if (!_formKey.currentState!.validate()) return;
    AppState.instance.signIn(_nameCtrl.text);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Insets.xxxl),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: Insets.lg),
                Center(
                  child: Image.asset(
                    'assets/images/arch_logo.png',
                    width: 96,
                    filterQuality: FilterQuality.high,
                  ),
                ),
                const SizedBox(height: Insets.xxxl),
                Text('MEMBER SIGN-IN',
                    style: AppText.eyebrow.copyWith(color: AppColors.accent)),
                const SizedBox(height: Insets.sm),
                Text('Welcome to your church.',
                    style: AppText.displayLg.copyWith(color: Colors.white)),
                const SizedBox(height: Insets.sm),
                Text(
                  'Sign in as a member of ${state.churchName} to access groceries, '
                  'finance, business support and courses.',
                  style: AppText.bodyMd
                      .copyWith(color: Colors.white.withValues(alpha: 0.8)),
                ),
                const SizedBox(height: Insets.xxxl),
                _label('Full name'),
                const SizedBox(height: Insets.sm),
                TextFormField(
                  controller: _nameCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(hintText: 'e.g. John Dube'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
                ),
                const SizedBox(height: Insets.xl),
                _label('Phone number'),
                const SizedBox(height: Insets.sm),
                TextFormField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(hintText: 'e.g. 082 000 0000'),
                  validator: (v) =>
                      (v == null || v.trim().length < 6) ? 'Enter a valid number' : null,
                ),
                const SizedBox(height: Insets.xl),
                _churchField(state.churchName),
                const SizedBox(height: Insets.xxxl),
                ElevatedButton(
                  onPressed: _continue,
                  child: const Text('Continue'),
                ),
                const SizedBox(height: Insets.lg),
                Center(
                  child: Text(
                    'New here? Continuing registers you as a church member.',
                    textAlign: TextAlign.center,
                    style: AppText.bodySm
                        .copyWith(color: Colors.white.withValues(alpha: 0.7)),
                  ),
                ),
                const SizedBox(height: Insets.xxxl),
                const Center(child: WdfBadge(onDark: true)),
                const SizedBox(height: Insets.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) =>
      Text(text, style: AppText.bodySmStrong.copyWith(color: Colors.white));

  /// Read-only church chip — the church is fixed for this demo.
  Widget _churchField(String church) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Insets.lg,
        vertical: Insets.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.canvasSoft,
        borderRadius: Corners.rSm,
        border: Border.all(color: AppColors.hairline),
      ),
      child: Row(
        children: [
          const Icon(Icons.church_outlined, size: 20, color: AppColors.primary),
          const SizedBox(width: Insets.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('YOUR CHURCH',
                    style: AppText.eyebrow.copyWith(fontSize: 10)),
                const SizedBox(height: 2),
                Text(church, style: AppText.bodyMdStrong),
              ],
            ),
          ),
          const Icon(Icons.verified, size: 18, color: AppColors.primary),
        ],
      ),
    );
  }
}
