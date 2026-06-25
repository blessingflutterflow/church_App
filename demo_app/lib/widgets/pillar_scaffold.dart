import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_dimens.dart';

/// Shared chrome for every pillar screen: a full-bleed accent hero band
/// (in the pillar's category colour) over a white content area.
class PillarScaffold extends StatelessWidget {
  final Color accent;
  final IconData icon;
  final String eyebrow;
  final String title;
  final String tagline;
  final List<Widget> children;
  final Widget? bottomBar;

  /// Optional photo behind the hero band. A colour gradient is overlaid so the
  /// white header text stays legible.
  final String? heroImage;

  const PillarScaffold({
    super.key,
    required this.accent,
    required this.icon,
    required this.eyebrow,
    required this.title,
    required this.tagline,
    required this.children,
    this.bottomBar,
    this.heroImage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      bottomNavigationBar: bottomBar,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _hero(context)),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
                Insets.xxxl, Insets.xxl, Insets.xxxl, Insets.xxxl),
            sliver: SliverList(
              delegate: SliverChildListDelegate(children),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hero(BuildContext context) {
    final content = SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
            Insets.lg, Insets.sm, Insets.xxxl, Insets.xxxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(Insets.md),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: Colors.white, size: 22),
                ),
                const SizedBox(width: Insets.lg),
              ],
            ),
            const SizedBox(height: Insets.lg),
            Padding(
              padding: const EdgeInsets.only(left: Insets.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    eyebrow.toUpperCase(),
                    style: AppText.eyebrow.copyWith(
                        color: Colors.white.withValues(alpha: 0.9)),
                  ),
                  const SizedBox(height: Insets.sm),
                  Text(title,
                      style: AppText.displayXl.copyWith(color: Colors.white)),
                  const SizedBox(height: Insets.sm),
                  Text(
                    tagline,
                    style: AppText.bodyMd.copyWith(
                        color: Colors.white.withValues(alpha: 0.92)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    if (heroImage == null) {
      return Container(width: double.infinity, color: accent, child: content);
    }

    // Photo hero: image → accent scrim gradient (for legibility) → content.
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(heroImage!, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    accent.withValues(alpha: 0.55),
                    accent.withValues(alpha: 0.92),
                  ],
                ),
              ),
            ),
          ),
          content,
        ],
      ),
    );
  }
}

/// A standard white feature card with hairline border (Level 1 elevation).
class FeatureCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow>? shadow;
  final Color? border;
  final VoidCallback? onTap;

  const FeatureCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(Insets.xl),
    this.shadow,
    this.border,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      decoration: BoxDecoration(
        color: AppColors.canvas,
        borderRadius: Corners.rMd,
        border: Border.all(color: border ?? AppColors.hairline),
        boxShadow: shadow,
      ),
      padding: padding,
      child: child,
    );
    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: Corners.rMd,
        onTap: onTap,
        child: card,
      ),
    );
  }
}

/// Bottom-sheet confirmation shown after a member applies / orders.
/// Reinforces that the action was recorded to "My Activity".
Future<void> showAppliedSheet(
  BuildContext context, {
  required Color accent,
  required String title,
  required String message,
}) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.canvas,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (ctx) => Padding(
      padding: const EdgeInsets.all(Insets.xxxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(Insets.lg),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check_rounded, color: accent, size: 36),
            ),
          ),
          const SizedBox(height: Insets.xl),
          Text(title, textAlign: TextAlign.center, style: AppText.displaySm),
          const SizedBox(height: Insets.sm),
          Text(message, textAlign: TextAlign.center, style: AppText.bodyMd),
          const SizedBox(height: Insets.lg),
          Container(
            padding: const EdgeInsets.all(Insets.md),
            decoration: BoxDecoration(
              color: AppColors.canvasSoft,
              borderRadius: Corners.rSm,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.notifications_active_outlined,
                    size: 16, color: AppColors.bodyMid),
                const SizedBox(width: Insets.sm),
                Flexible(
                  child: Text('Saved to your activity — your church can see this.',
                      style: AppText.bodySm),
                ),
              ],
            ),
          ),
          const SizedBox(height: Insets.xl),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    ),
  );
}
