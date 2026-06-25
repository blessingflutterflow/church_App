import 'package:flutter/material.dart';
import '../data/pillars.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_dimens.dart';
import '../widgets/wdf_badge.dart';
import 'role_select_screen.dart';
import 'pillars/grocery_screen.dart';
import 'pillars/finance_screen.dart';
import 'pillars/salon_screen.dart';
import 'pillars/courses_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: state,
          builder: (context, _) {
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _header(context, state)),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                      Insets.xxxl, Insets.sm, Insets.xxxl, Insets.lg),
                  sliver: SliverToBoxAdapter(
                    child: Text('WHAT WOULD YOU LIKE TO DO?',
                        style: AppText.eyebrow.copyWith(color: AppColors.accent)),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: Insets.xxxl),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: Insets.lg,
                      crossAxisSpacing: Insets.lg,
                      childAspectRatio: 0.62,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _PillarCard(pillar: kPillars[i]),
                      childCount: kPillars.length,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: _footer(context)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _header(BuildContext context, AppState state) {
    final first = state.memberName.split(' ').first;
    return Container(
      padding: const EdgeInsets.fromLTRB(
          Insets.xxxl, Insets.xl, Insets.xxxl, Insets.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset('assets/images/arch_logo.png', width: 44),
              const SizedBox(width: Insets.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(state.churchName,
                        style: AppText.bodyMdStrong.copyWith(color: Colors.white)),
                    Text('${state.churchMembers} members',
                        style: AppText.bodySm
                            .copyWith(color: Colors.white.withValues(alpha: 0.7))),
                  ],
                ),
              ),
              _activityBell(context, state),
            ],
          ),
          const SizedBox(height: Insets.xxl),
          Text('Welcome,',
              style: AppText.bodyLg.copyWith(color: Colors.white.withValues(alpha: 0.8))),
          Text(first.isEmpty ? 'Member' : first,
              style: AppText.displayXl.copyWith(color: AppColors.accent)),
          const SizedBox(height: Insets.xs),
          Text(
            'Your church community hub — empowered by the WDF development ecosystem.',
            style: AppText.bodyMd.copyWith(color: Colors.white.withValues(alpha: 0.8)),
          ),
        ],
      ),
    );
  }

  Widget _activityBell(BuildContext context, AppState state) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: () => _showActivity(context, state),
          icon: const Icon(Icons.notifications_none_rounded),
          color: Colors.white,
        ),
        if (state.activityCount > 0)
          Positioned(
            right: 6,
            top: 6,
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
              child: Text(
                '${state.activityCount}',
                style: AppText.caption.copyWith(
                    color: Colors.white, fontSize: 10, height: 1),
              ),
            ),
          ),
      ],
    );
  }

  void _showActivity(BuildContext context, AppState state) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetCtx) => Padding(
        padding: const EdgeInsets.all(Insets.xxxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('MY ACTIVITY', style: AppText.eyebrow),
            const SizedBox(height: Insets.sm),
            if (state.activityCount == 0)
              Text(
                'Nothing yet. As you use the pillars, your activity will appear '
                'here — and your church can see your participation.',
                style: AppText.bodyMd,
              )
            else
              ...state.activity.take(8).map(
                    (a) => Padding(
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
                                if (a.detail != null)
                                  Text(a.detail!, style: AppText.bodySm),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            const SizedBox(height: Insets.sm),
            Divider(color: AppColors.hairline),
            const SizedBox(height: Insets.sm),
            Row(
              children: [
                Expanded(
                  child: Text('Signed in as ${state.memberName}',
                      style: AppText.bodySm),
                ),
                TextButton.icon(
                  onPressed: () {
                    Navigator.of(sheetCtx).pop();
                    state.signOut();
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const RoleSelectScreen()),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.logout, size: 18),
                  label: const Text('Sign out'),
                  style: TextButton.styleFrom(foregroundColor: AppColors.error),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _footer(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Insets.xxxl),
      child: Column(
        children: [
          Divider(color: Colors.white.withValues(alpha: 0.2)),
          const SizedBox(height: Insets.xl),
          const WdfBadge(onDark: true),
          const SizedBox(height: Insets.sm),
          Text(
            'World Development Fund · Church Economic Development',
            textAlign: TextAlign.center,
            style: AppText.caption.copyWith(color: Colors.white.withValues(alpha: 0.6)),
          ),
        ],
      ),
    );
  }
}

Widget _screenFor(String pillarId) {
  switch (pillarId) {
    case 'grocery':
      return const GroceryScreen();
    case 'finance':
      return const FinanceScreen();
    case 'salon':
      return const SalonScreen();
    case 'courses':
      return const CoursesScreen();
    default:
      return const GroceryScreen();
  }
}

class _PillarCard extends StatelessWidget {
  final Pillar pillar;
  const _PillarCard({required this.pillar});

  @override
  Widget build(BuildContext context) {
    // Grocery keeps a white title; the rest use the gold accent.
    final titleColor =
        pillar.id == 'grocery' ? Colors.white : AppColors.accent;
    return Material(
      color: pillar.color,
      borderRadius: Corners.rMd,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => _screenFor(pillar.id)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Badge image area — gets the larger share (60%) so the logos
            // shine. Full badge shows on a white plate, no title overlapping.
            Expanded(
              flex: 3,
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(Insets.xs),
                child: Image.asset(pillar.image, fit: BoxFit.contain),
              ),
            ),
            // Solid colour title bar — smaller share (40%) but enough room.
            Expanded(
              flex: 2,
              child: Container(
                color: pillar.color,
                padding: const EdgeInsets.symmetric(
                    horizontal: Insets.md, vertical: Insets.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      pillar.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.displaySm
                          .copyWith(color: titleColor, fontSize: 16.5, height: 1.15),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      pillar.tagline,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.bodySm.copyWith(
                          color: Colors.white.withValues(alpha: 0.95),
                          height: 1.2),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
