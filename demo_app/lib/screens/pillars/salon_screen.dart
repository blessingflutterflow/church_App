import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_dimens.dart';
import '../../widgets/pillar_scaffold.dart';

const _accent = AppColors.pillarSalon;

class _Service {
  final String name;
  final int price;
  final String duration;
  final IconData icon;
  const _Service(this.name, this.price, this.duration, this.icon);
}

const List<_Service> _services = [
  _Service('Haircut', 80, '30 min', Icons.content_cut),
  _Service('Wash & Blow Dry', 120, '45 min', Icons.dry_cleaning_outlined),
  _Service('Braiding', 250, '2 hrs', Icons.waves_outlined),
  _Service('Hair Colouring', 350, '2 hrs', Icons.palette_outlined),
  _Service('Manicure (Nails)', 150, '45 min', Icons.back_hand_outlined),
  _Service('Pedicure', 180, '1 hr', Icons.spa_outlined),
  _Service('Gel Nails', 220, '1 hr', Icons.brush_outlined),
  _Service('Beard Trim & Shave', 60, '20 min', Icons.face_retouching_natural),
  _Service('Makeup', 300, '1 hr', Icons.auto_awesome_outlined),
  _Service('Facial Treatment', 200, '1 hr', Icons.face_outlined),
];

const List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
const List<String> _slots = [
  '09:00',
  '10:00',
  '11:00',
  '13:00',
  '14:00',
  '15:00',
  '16:00',
];

class SalonScreen extends StatelessWidget {
  const SalonScreen({super.key});

  void _openBooking(BuildContext context, _Service s) {
    String? day;
    String? slot;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: EdgeInsets.only(
            left: Insets.xxxl,
            right: Insets.xxxl,
            top: Insets.xxxl,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + Insets.xxxl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('BOOK · ${s.name.toUpperCase()}', style: AppText.eyebrow),
              const SizedBox(height: Insets.sm),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text('R${s.price}', style: AppText.displaySm),
                  const SizedBox(width: Insets.sm),
                  Text(s.duration, style: AppText.bodySm),
                ],
              ),
              const SizedBox(height: Insets.xl),
              Text('Choose a day', style: AppText.bodySmStrong),
              const SizedBox(height: Insets.sm),
              Wrap(
                spacing: Insets.sm,
                runSpacing: Insets.sm,
                children: _days
                    .map((d) => _chip(d, day == d,
                        () => setSheet(() => day = d)))
                    .toList(),
              ),
              const SizedBox(height: Insets.lg),
              Text('Choose a time', style: AppText.bodySmStrong),
              const SizedBox(height: Insets.sm),
              Wrap(
                spacing: Insets.sm,
                runSpacing: Insets.sm,
                children: _slots
                    .map((t) => _chip(t, slot == t,
                        () => setSheet(() => slot = t)))
                    .toList(),
              ),
              const SizedBox(height: Insets.xl),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: _accent),
                onPressed: (day == null || slot == null)
                    ? null
                    : () {
                        Navigator.of(ctx).pop();
                        AppState.instance.track(
                          'Hairdresser and Beauty',
                          'Booked ${s.name}',
                          detail: '$day · $slot · R${s.price}',
                        );
                        showAppliedSheet(
                          context,
                          accent: _accent,
                          title: 'Booking confirmed',
                          message:
                              'Your ${s.name} is booked for $day at $slot '
                              '(R${s.price}) at the ${AppState.instance.churchName} '
                              'salon. See you there!',
                        );
                      },
                child: const Text('Confirm booking'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: Insets.lg, vertical: Insets.sm),
        decoration: BoxDecoration(
          color: selected ? _accent : AppColors.canvas,
          borderRadius: Corners.rSm,
          border: Border.all(
              color: selected ? _accent : AppColors.hairline),
        ),
        child: Text(
          label,
          style: AppText.bodySmStrong.copyWith(
              color: selected ? Colors.white : AppColors.ink),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PillarScaffold(
      accent: _accent,
      icon: Icons.content_cut_outlined,
      eyebrow: 'Pillar · Hair & Beauty',
      title: 'Hairdresser & Beauty',
      tagline: 'Book a hair, nails or beauty service at your church salon.',
      heroImage: 'assets/images/salon_hero.jpg',
      children: [
        Text('OUR SERVICES', style: AppText.eyebrow),
        const SizedBox(height: Insets.lg),
        for (final s in _services) ...[
          _serviceCard(context, s),
          const SizedBox(height: Insets.md),
        ],
        const SizedBox(height: Insets.sm),
        Row(
          children: [
            const Icon(Icons.info_outline, size: 16, color: AppColors.bodyMid),
            const SizedBox(width: Insets.sm),
            Expanded(
              child: Text(
                'A community salon run by your church — empowered by WDF.',
                style: AppText.bodySm,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _serviceCard(BuildContext context, _Service s) {
    return FeatureCard(
      padding: const EdgeInsets.all(Insets.lg),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(Insets.md),
            decoration: BoxDecoration(
              color: _accent.withValues(alpha: 0.12),
              borderRadius: Corners.rSm,
            ),
            child: Icon(s.icon, color: _accent, size: 24),
          ),
          const SizedBox(width: Insets.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.name, style: AppText.bodyMdStrong),
                const SizedBox(height: 2),
                Text('${s.duration} · R${s.price}', style: AppText.bodySm),
              ],
            ),
          ),
          const SizedBox(width: Insets.sm),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _accent,
              minimumSize: const Size(0, 40),
              padding: const EdgeInsets.symmetric(horizontal: Insets.lg),
            ),
            onPressed: () => _openBooking(context, s),
            child: const Text('Book'),
          ),
        ],
      ),
    );
  }
}
