import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_dimens.dart';
import '../../widgets/pillar_scaffold.dart';

const _accent = AppColors.pillarFinance;

class _Tier {
  final String name;
  final int price;
  final String blurb;
  final List<String> perks;
  final bool featured;
  const _Tier(this.name, this.price, this.blurb, this.perks,
      {this.featured = false});
}

const List<_Tier> _tiers = [
  _Tier('BASIC', 299, 'Essential cover to get started', [
    'Primary healthcare access',
    'Funeral cover up to R10 000',
    'Basic savings wallet',
    'Member discounts at the church store',
  ]),
  _Tier('STANDARD', 399, 'More cover, more opportunity', [
    'Everything in Basic',
    'Private clinic visits',
    'Funeral cover up to R30 000',
    'Small-business starter access',
    'Bursary application priority',
  ]),
  _Tier('PLATINUM', 499, 'Full family + business power', [
    'Everything in Standard',
    'Full family healthcare',
    'Funeral cover up to R50 000',
    'Business funding eligibility',
    'Investment & savings account',
    'Cooperative equity support',
  ], featured: true),
];

class FinanceScreen extends StatelessWidget {
  const FinanceScreen({super.key});

  void _apply(BuildContext context, _Tier t) {
    AppState.instance.track('Personal Finance', 'Applied for ${t.name} plan',
        detail: 'R${t.price}/month');
    showAppliedSheet(
      context,
      accent: _accent,
      title: '${t.name} application received',
      message:
          'Your application for the ${t.name} plan (R${t.price}/month) has been '
          'submitted to WDF financial services for approval.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return PillarScaffold(
      accent: _accent,
      icon: Icons.account_balance_wallet_outlined,
      eyebrow: 'Pillar · Financial Inclusion',
      title: 'Personal Finance',
      tagline:
          'Healthcare, savings and business access bundled into one membership plan.',
      heroImage: 'assets/images/finance_hero.jpg',
      children: [
        Text('CHOOSE YOUR PLAN', style: AppText.eyebrow),
        const SizedBox(height: Insets.lg),
        for (final t in _tiers) ...[
          _tierCard(context, t),
          const SizedBox(height: Insets.lg),
        ],
        const SizedBox(height: Insets.sm),
        Row(
          children: [
            const Icon(Icons.verified_user_outlined,
                size: 16, color: AppColors.bodyMid),
            const SizedBox(width: Insets.sm),
            Expanded(
              child: Text(
                'Backed by Monarch Finance Group · Powered by WDF',
                style: AppText.bodySm,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _tierCard(BuildContext context, _Tier t) {
    final dark = t.featured;
    final bg = dark ? AppColors.primary : AppColors.canvas;
    final ink = dark ? Colors.white : AppColors.ink;
    final sub = dark ? Colors.white.withValues(alpha: 0.85) : AppColors.bodyMid;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: Corners.rMd,
        border: Border.all(color: dark ? bg : AppColors.hairline),
        boxShadow: dark ? Shadows.layeredStrong : null,
      ),
      padding: const EdgeInsets.all(Insets.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(t.name,
                  style: AppText.displaySm.copyWith(color: ink)),
              const SizedBox(width: Insets.md),
              if (t.featured)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Insets.sm, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: Corners.rSm,
                  ),
                  child: Text('MOST POPULAR',
                      style: AppText.caption.copyWith(
                          color: Colors.white, fontSize: 10)),
                ),
            ],
          ),
          const SizedBox(height: Insets.xs),
          Text(t.blurb, style: AppText.bodySm.copyWith(color: sub)),
          const SizedBox(height: Insets.lg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('R${t.price}',
                  style: AppText.displayXl.copyWith(color: ink)),
              const SizedBox(width: 4),
              Text('/month', style: AppText.bodyMd.copyWith(color: sub)),
            ],
          ),
          const SizedBox(height: Insets.lg),
          ...t.perks.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: Insets.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle,
                        size: 18,
                        color: dark ? AppColors.accent : _accent),
                    const SizedBox(width: Insets.sm),
                    Expanded(
                      child: Text(p,
                          style: AppText.bodyMd.copyWith(color: ink)),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: Insets.lg),
          SizedBox(
            width: double.infinity,
            child: dark
                ? ElevatedButton(
                    onPressed: () => _apply(context, t),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primary,
                    ),
                    child: Text('Apply for ${t.name}'),
                  )
                : OutlinedButton(
                    onPressed: () => _apply(context, t),
                    child: Text('Apply for ${t.name}'),
                  ),
          ),
        ],
      ),
    );
  }
}
