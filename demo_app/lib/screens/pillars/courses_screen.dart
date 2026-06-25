import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_dimens.dart';
import '../../widgets/pillar_scaffold.dart';

const _accent = AppColors.pillarCourses;

class _Course {
  final String name;
  final String duration;
  final String level;
  final IconData icon;
  const _Course(this.name, this.duration, this.level, this.icon);
}

const List<_Course> _courses = [
  _Course('Baking & Confectionery', '3 months', 'Beginner', Icons.cake_outlined),
  _Course('Computer Literacy', '2 months', 'Beginner', Icons.computer_outlined),
  _Course('Hairdressing & Beauty', '4 months', 'Certificate', Icons.cut_outlined),
  _Course('Small Business Management', '3 months', 'Certificate', Icons.business_center_outlined),
  _Course('Sewing & Tailoring', '4 months', 'Beginner', Icons.checkroom_outlined),
  _Course('Bookkeeping & Accounts', '6 months', 'Diploma', Icons.calculate_outlined),
];

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  void _applyCourse(BuildContext context, _Course c) {
    AppState.instance.track('Courses & Bursaries', 'Applied for ${c.name}',
        detail: '${c.duration} · ${c.level}');
    showAppliedSheet(
      context,
      accent: _accent,
      title: 'Course application received',
      message:
          'You have applied for "${c.name}". Your church will confirm your '
          'place once the next intake opens.',
    );
  }

  void _applyBursary(BuildContext context) {
    AppState.instance.track('Courses & Bursaries', 'Applied for a bursary',
        detail: 'Full funding request');
    showAppliedSheet(
      context,
      accent: _accent,
      title: 'Bursary application received',
      message:
          'Your bursary request has been submitted to WDF. A liaison officer '
          'will assess your eligibility through ${AppState.instance.churchName}.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return PillarScaffold(
      accent: _accent,
      icon: Icons.school_outlined,
      eyebrow: 'Pillar · Education',
      title: 'Courses & Bursaries',
      tagline: 'Learn a new skill and apply for funding through your church.',
      heroImage: 'assets/images/courses_hero.jpg',
      children: [
        _bursaryBanner(context),
        const SizedBox(height: Insets.xxl),
        Text('AVAILABLE COURSES', style: AppText.eyebrow),
        const SizedBox(height: Insets.lg),
        for (final c in _courses) ...[
          _courseCard(context, c),
          const SizedBox(height: Insets.lg),
        ],
      ],
    );
  }

  Widget _bursaryBanner(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: Corners.rMd,
        boxShadow: Shadows.layered,
      ),
      padding: const EdgeInsets.all(Insets.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('WDF BURSARY FUND',
              style: AppText.eyebrow.copyWith(
                  color: Colors.white.withValues(alpha: 0.85))),
          const SizedBox(height: Insets.sm),
          Text('Study for free.',
              style: AppText.displaySm.copyWith(color: Colors.white)),
          const SizedBox(height: Insets.xs),
          Text(
            'Apply for a full bursary to cover any course fees as a member of '
            'your church.',
            style: AppText.bodyMd.copyWith(
                color: Colors.white.withValues(alpha: 0.9)),
          ),
          const SizedBox(height: Insets.lg),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
            ),
            onPressed: () => _applyBursary(context),
            child: const Text('Apply for a bursary'),
          ),
        ],
      ),
    );
  }

  Widget _courseCard(BuildContext context, _Course c) {
    return FeatureCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(Insets.md),
            decoration: BoxDecoration(
              color: _accent.withValues(alpha: 0.12),
              borderRadius: Corners.rSm,
            ),
            child: Icon(c.icon, color: _accent, size: 26),
          ),
          const SizedBox(width: Insets.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.name, style: AppText.bodyMdStrong),
                const SizedBox(height: 2),
                Text('${c.duration} · ${c.level}', style: AppText.bodySm),
              ],
            ),
          ),
          const SizedBox(width: Insets.sm),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 40),
              padding: const EdgeInsets.symmetric(horizontal: Insets.lg),
            ),
            onPressed: () => _applyCourse(context, c),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }
}
