import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeViewWidget extends StatelessWidget {
  const HomeViewWidget({
    super.key,
    this.onExploreWork,
    this.onContactTap,
  });

  final VoidCallback? onExploreWork;
  final VoidCallback? onContactTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = AppSpacing.sectionPadding(width);
    final isWide = Responsive.isDesktop(context) || Responsive.isTablet(context);
    final isMobile = Responsive.isMobile(context);
    final colors = context.colors;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: colors.heroGradient,
        border: Border(
          bottom: BorderSide(color: colors.border),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          isMobile ? 104 : 128,
          horizontalPadding,
          isMobile ? AppSpacing.lg : AppSpacing.xl,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: AppSpacing.contentMaxWidth(width),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 7,
                        child: _HeroCopy(
                          onExploreWork: onExploreWork,
                          onContactTap: onContactTap,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      const Expanded(
                        flex: 5,
                        child: _EditorialPortraitCard(),
                      ),
                    ],
                  )
                else ...[
                  _HeroCopy(
                    onExploreWork: onExploreWork,
                    onContactTap: onContactTap,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const _EditorialPortraitCard(),
                ],
                const SizedBox(height: AppSpacing.lg),
                const RevealOnScroll(
                  delay: Duration(milliseconds: 300),
                  offsetY: 16,
                  child: _HeroMetricsStrip(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.onExploreWork,
    required this.onContactTap,
  });

  final VoidCallback? onExploreWork;
  final VoidCallback? onContactTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isMobile = Responsive.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const RevealOnScroll(
          offsetY: 12,
          child: _AvailabilityBadge(),
        ),
        const SizedBox(height: 24),
        RevealOnScroll(
          delay: const Duration(milliseconds: 70),
          offsetY: 18,
          child: Text(
            Constant.fullName,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: isMobile ? 42 : 64,
                  color: colors.textPrimary,
                ),
          ),
        ),
        const SizedBox(height: 8),
        RevealOnScroll(
          delay: const Duration(milliseconds: 130),
          offsetY: 18,
          child: Text(
            Constant.roleTitle,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isMobile ? 26 : 38,
                  fontWeight: FontWeight.w500,
                  color: colors.textSecondary,
                  letterSpacing: -0.8,
                ),
          ),
        ),
        const SizedBox(height: 20),
        RevealOnScroll(
          delay: const Duration(milliseconds: 190),
          offsetY: 16,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              Constant.heroSummary,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: isMobile ? 15.5 : 17.5,
                    height: 1.65,
                    color: colors.textSecondary,
                  ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        RevealOnScroll(
          delay: const Duration(milliseconds: 250),
          offsetY: 14,
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: onExploreWork,
                icon: const Icon(Icons.arrow_downward_rounded, size: 17),
                label: const Text('Explore Selected Work'),
              ),
              OutlinedButton.icon(
                onPressed: _openResume,
                icon: const Icon(Icons.download_rounded, size: 17),
                label: const Text('Download Resume'),
              ),
              TextButton.icon(
                onPressed: onContactTap,
                icon: const Icon(Icons.mail_outline_rounded, size: 17),
                label: const Text('Get in Touch'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _openResume() async {
    final uri = Uri.parse(Constant.resumeDownloadLink);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _AvailabilityBadge extends StatefulWidget {
  const _AvailabilityBadge();

  @override
  State<_AvailabilityBadge> createState() => _AvailabilityBadgeState();
}

class _AvailabilityBadgeState extends State<_AvailabilityBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return RepaintBoundary(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final pulse = 0.4 + (_controller.value * 0.6);
              return Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: colors.statusGreen,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: colors.statusGreen.withValues(alpha: pulse * 0.5),
                      blurRadius: 6,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 9),
          Flexible(
            child: Text(
              'AVAILABLE FOR OPPORTUNITIES · ${Constant.locationLabel.toUpperCase()}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.monoStyle(
                context,
                fontSize: Responsive.isMobile(context) ? 10 : 11,
                fontWeight: FontWeight.w500,
                letterSpacing: Responsive.isMobile(context) ? 0.5 : 0.9,
                color: colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class _EditorialPortraitCard extends StatefulWidget {
  const _EditorialPortraitCard();

  @override
  State<_EditorialPortraitCard> createState() => _EditorialPortraitCardState();
}

class _EditorialPortraitCardState extends State<_EditorialPortraitCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isMobile = Responsive.isMobile(context);

    return RevealOnScroll(
      delay: const Duration(milliseconds: 160),
      offsetY: 22,
      child: Align(
        alignment: isMobile ? Alignment.center : Alignment.centerRight,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isMobile ? 380 : 410),
          child: MouseRegion(
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _hovered ? colors.borderStrong : colors.border,
                ),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadow,
                    blurRadius: _hovered ? 42 : 32,
                    offset: Offset(0, _hovered ? 20 : 14),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: AspectRatio(
                      aspectRatio: 4 / 5,
                      child: AnimatedScale(
                        scale: _hovered ? 1.03 : 1.0,
                        duration: const Duration(milliseconds: 380),
                        curve: Curves.easeOutCubic,
                        child: Image.asset(
                          Constant.profilePortrait,
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.35, 0),
                          cacheWidth: 840,
                          filterQuality: FilterQuality.medium,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                Constant.currentCompany,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                      fontSize: 13,
                                      color: colors.textPrimary,
                                    ),
                              ),
                              Text(
                                'Senior Software Engineer',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontSize: 12,
                                      color: colors.textMuted,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: colors.accentSoft,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'FLUTTER · SPRING BOOT',
                            style: AppTheme.monoStyle(
                              context,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.7,
                              color: colors.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroMetricsStrip extends StatelessWidget {
  const _HeroMetricsStrip();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 760
              ? 4
              : constraints.maxWidth >= 420
                  ? 2
                  : 1;

          if (columns == 4) {
            return IntrinsicHeight(
              child: Row(
                children: [
                  for (var i = 0; i < Constant.heroMetrics.length; i++) ...[
                    if (i > 0)
                      VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: colors.border,
                      ),
                    Expanded(
                      child: _MetricCell(
                        value: Constant.heroMetrics[i].value,
                        label: Constant.heroMetrics[i].label,
                      ),
                    ),
                  ],
                ],
              ),
            );
          }

          return Wrap(
            children: [
              for (var i = 0; i < Constant.heroMetrics.length; i++)
                SizedBox(
                  width: constraints.maxWidth / columns,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        top: i >= columns
                            ? BorderSide(color: colors.border)
                            : BorderSide.none,
                        left: columns > 1 && i.isOdd
                            ? BorderSide(color: colors.border)
                            : BorderSide.none,
                      ),
                    ),
                    child: _MetricCell(
                      value: Constant.heroMetrics[i].value,
                      label: Constant.heroMetrics[i].label,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedMetricValue(
            text: value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            style: AppTheme.monoStyle(
              context,
              fontSize: 10.5,
              letterSpacing: 0.9,
              color: colors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
