import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_dimens.dart';
import '../role_select_screen.dart';

/// The pastor's management dashboard — modelled on the Chmeetings admin view,
/// re-themed to Arch of God blue/gold. Static church figures sit alongside
/// LIVE cards driven by the member activity the app records.
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  void _logout(BuildContext context) {
    AppState.instance.logoutAdmin();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const RoleSelectScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    return Scaffold(
      backgroundColor: AppColors.canvasSoft,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Column(
          children: [
            Text('Arch of God Ministries',
                style: AppText.bodyMdStrong.copyWith(color: Colors.white)),
            Text('Admin Dashboard',
                style: AppText.caption
                    .copyWith(color: Colors.white.withValues(alpha: 0.85))),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: state,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(Insets.lg),
            children: [
              _sectionLabel('CONGREGATION'),
              _grid([
                _stat('Members', '${state.churchMembers}',
                    footer: '47 This Year', color: AppColors.primary),
                _stat('Families', '128', color: AppColors.primary),
                _stat('Households', '142', color: AppColors.primary),
                _stat('Groups', '12', color: AppColors.primary),
                _stat('New Members', '8',
                    sub: 'This Month', footer: '47 This Year',
                    color: AppColors.accentDark),
                _stat('Events', '3',
                    sub: 'This Month', color: AppColors.accentDark),
                _stat('Contributions', 'R12 450',
                    sub: 'Last Week', footer: 'R48 900 This Month',
                    color: AppColors.success),
                _stat('Pending Follow-Ups', '5',
                    footer: '23 Done', color: AppColors.error),
              ]),
              const SizedBox(height: Insets.xl),
              _sectionLabel('ARCH OF GOD PROGRAMME ACTIVITY'),
              _grid([
                _stat('Grocery Orders',
                    '${state.activityCountFor('Grocery Store')}',
                    sub: 'via the store', color: AppColors.pillarGrocery),
                _stat('Finance Applications',
                    '${state.activityCountFor('Personal Finance')}',
                    sub: 'membership plans', color: AppColors.pillarFinance),
                _stat('Salon Bookings',
                    '${state.activityCountFor('Hairdresser and Beauty')}',
                    sub: 'services booked', color: AppColors.pillarSalon),
                _stat('Courses & Bursaries',
                    '${state.activityCountFor('Courses & Bursaries')}',
                    sub: 'applications', color: AppColors.pillarCourses),
              ]),
              const SizedBox(height: Insets.xl),
              _recentActivity(state),
              const SizedBox(height: Insets.xl),
              _sectionLabel('UPCOMING EVENTS IN 30 DAYS'),
              _emptyState('No upcoming events'),
              const SizedBox(height: Insets.xl),
              _sectionLabel('ATTENDANCE (PAST 30 DAYS)'),
              _emptyState('No attendance data yet'),
              const SizedBox(height: Insets.xxl),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionLabel(String text) => Padding(
        padding: const EdgeInsets.fromLTRB(Insets.xs, 0, 0, Insets.md),
        child: Text(text,
            style: AppText.eyebrow.copyWith(color: AppColors.bodyMid)),
      );

  Widget _grid(List<Widget> cards) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: Insets.md,
      crossAxisSpacing: Insets.md,
      childAspectRatio: 1.25,
      children: cards,
    );
  }

  Widget _stat(String label, String value,
      {String? sub, String? footer, required Color color}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.canvas,
        borderRadius: Corners.rMd,
        boxShadow: Shadows.layered,
      ),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(Insets.md),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(value,
                      style: AppText.displayLg.copyWith(color: color)),
                  const SizedBox(height: 2),
                  Text(label,
                      textAlign: TextAlign.center,
                      style: AppText.bodySmStrong),
                  if (sub != null)
                    Text(sub,
                        textAlign: TextAlign.center, style: AppText.bodySm),
                ],
              ),
            ),
          ),
          if (footer != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                  horizontal: Insets.md, vertical: Insets.sm),
              decoration: const BoxDecoration(
                color: AppColors.canvasSoft,
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(Corners.md)),
              ),
              child: Text(footer,
                  textAlign: TextAlign.center,
                  style: AppText.caption.copyWith(color: AppColors.bodyMid)),
            ),
        ],
      ),
    );
  }

  Widget _recentActivity(AppState state) {
    final items = state.activity.take(8).toList();
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.canvas,
        borderRadius: Corners.rMd,
        boxShadow: Shadows.layered,
      ),
      padding: const EdgeInsets.all(Insets.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('RECENT MEMBER ACTIVITY', style: AppText.eyebrow),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: Insets.sm, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: Corners.rSm,
                ),
                child: Text('${state.activityCount}',
                    style: AppText.caption.copyWith(color: Colors.white)),
              ),
            ],
          ),
          const SizedBox(height: Insets.md),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Insets.md),
              child: Text(
                'No member activity recorded yet. As members use the '
                'grocery store, finance, salon and courses, it appears here.',
                style: AppText.bodySm,
              ),
            )
          else
            ...items.map((a) => Padding(
                  padding: const EdgeInsets.only(bottom: Insets.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle,
                          size: 18, color: AppColors.success),
                      const SizedBox(width: Insets.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(a.title, style: AppText.bodyMdStrong),
                            Text(
                              '${a.member} · ${a.pillar}'
                              '${a.detail != null ? ' · ${a.detail}' : ''}',
                              style: AppText.bodySm,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )),
        ],
      ),
    );
  }

  Widget _emptyState(String text) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.canvas,
        borderRadius: Corners.rMd,
        boxShadow: Shadows.layered,
      ),
      padding: const EdgeInsets.symmetric(vertical: Insets.xxxl),
      child: Column(
        children: [
          const Icon(Icons.info_outline, color: AppColors.mute, size: 28),
          const SizedBox(height: Insets.sm),
          Text(text, style: AppText.bodySm),
        ],
      ),
    );
  }
}
