import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/bd_analog_clock_widget.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/moving_globe_widget.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/skills_widget.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/social_media_widget.dart';

class AboutViewWidget extends StatelessWidget {
  const AboutViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final padding = AppSpacing.sectionPadding(width);
    final isWide = Responsive.isDesktop(context) || Responsive.isTablet(context);
    final colors = context.colors;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.background,
        border: Border(
          bottom: BorderSide(color: colors.border),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: AppSpacing.xl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSpacing.contentMaxWidth(width)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeaderWidget(
                eyebrow: '01 / About',
                title: 'Engineering software built to last.',
                subtitle: Constant.aboutMeShort,
              ),
              const SizedBox(height: AppSpacing.lg),
              if (isWide)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Expanded(
                        flex: 7,
                        child: RevealOnScroll(
                          offsetY: 20,
                          child: _BioBentoCard(),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        flex: 5,
                        child: Column(
                          children: const [
                            IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: RevealOnScroll(
                                      delay: Duration(milliseconds: 90),
                                      offsetY: 20,
                                      child: MovingGlobeCard(),
                                    ),
                                  ),
                                  SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: RevealOnScroll(
                                      delay: Duration(milliseconds: 160),
                                      offsetY: 20,
                                      child: BdAnalogClockCard(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: AppSpacing.sm),
                            Expanded(
                              child: RevealOnScroll(
                                delay: Duration(milliseconds: 220),
                                offsetY: 20,
                                child: _HighlightsBentoCard(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              else
                const Column(
                  children: [
                    RevealOnScroll(child: _BioBentoCard()),
                    SizedBox(height: AppSpacing.sm),
                    RevealOnScroll(
                      delay: Duration(milliseconds: 80),
                      child: BdAnalogClockCard(),
                    ),
                    SizedBox(height: AppSpacing.sm),
                    RevealOnScroll(
                      delay: Duration(milliseconds: 120),
                      child: MovingGlobeCard(),
                    ),
                    SizedBox(height: AppSpacing.sm),
                    RevealOnScroll(
                      delay: Duration(milliseconds: 160),
                      child: _HighlightsBentoCard(),
                    ),
                  ],
                ),
              const SizedBox(height: AppSpacing.md),
              const _TechStackHeader(),
              const SizedBox(height: AppSpacing.sm),
              const SkillsWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class _BioBentoCard extends StatelessWidget {
  const _BioBentoCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isMobile = Responsive.isMobile(context);

    return GlassCardWidget(
      padding: EdgeInsets.all(isMobile ? 20 : 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colors.border),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(11),
                  child: Transform.scale(
                    scale: 1.85,
                    alignment: const Alignment(0.62, -0.05),
                    child: Image.asset(
                      Constant.profilePortrait,
                      fit: BoxFit.cover,
                      cacheWidth: 240,
                      filterQuality: FilterQuality.medium,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Constant.legalName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 16,
                            color: colors.textPrimary,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${Constant.roleTitle} · ${Constant.currentCompany}',
                      style: AppTheme.monoStyle(
                        context,
                        fontSize: 11,
                        letterSpacing: 0.4,
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            Constant.aboutMeLong,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colors.textPrimary.withValues(alpha: 0.9),
                  fontSize: 15.5,
                ),
          ),
          const SizedBox(height: 14),
          Text(
            Constant.aboutMeSecondParagraph,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
          ),
          const SizedBox(height: 24),
          Divider(color: colors.border),
          const SizedBox(height: 20),
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < Constant.principles.length; i++) ...[
                  if (i > 0) const SizedBox(height: 14),
                  _PrincipleItem(
                    index: '0${i + 1}',
                    title: Constant.principles[i].title,
                    description: Constant.principles[i].description,
                  ),
                ],
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < Constant.principles.length; i++) ...[
                  if (i > 0) const SizedBox(width: 16),
                  Expanded(
                    child: _PrincipleItem(
                      index: '0${i + 1}',
                      title: Constant.principles[i].title,
                      description: Constant.principles[i].description,
                    ),
                  ),
                ],
              ],
            ),
          const SizedBox(height: 24),
          Divider(color: colors.border),
          const SizedBox(height: 18),
          Row(
            children: [
              Text(
                'CONNECT',
                style: AppTheme.monoStyle(
                  context,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: colors.textMuted,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(child: SocialMediaWidget(compact: true)),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrincipleItem extends StatelessWidget {
  const _PrincipleItem({
    required this.index,
    required this.title,
    required this.description,
  });

  final String index;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          index,
          style: AppTheme.monoStyle(
            context,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: colors.accent,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontSize: 14,
                color: colors.textPrimary,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 12.5,
                color: colors.textSecondary,
              ),
        ),
      ],
    );
  }
}

class _HighlightsBentoCard extends StatelessWidget {
  const _HighlightsBentoCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GlassCardWidget(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'AT A GLANCE',
            style: AppTheme.monoStyle(
              context,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: colors.textMuted,
            ),
          ),
          const SizedBox(height: 14),
          Column(
            children: [
              for (var row = 0; row < Constant.aboutHighlights.length; row += 2) ...[
                if (row > 0) const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _HighlightTile(item: Constant.aboutHighlights[row]),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: row + 1 < Constant.aboutHighlights.length
                          ? _HighlightTile(
                              item: Constant.aboutHighlights[row + 1],
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _HighlightTile extends StatelessWidget {
  const _HighlightTile({required this.item});

  final ({String value, String label, String detail}) item;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedMetricValue(
            text: item.value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: colors.accent,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 12.5,
                  color: colors.textPrimary,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            item.detail,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 11.5,
                  color: colors.textMuted,
                ),
          ),
        ],
      ),
    );
  }
}

class _TechStackHeader extends StatelessWidget {
  const _TechStackHeader();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Row(
        children: [
          Text(
            'TECHNICAL STACK & TOOLING',
            style: AppTheme.monoStyle(
              context,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.3,
              color: colors.textMuted,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(child: Divider(color: colors.border)),
        ],
      ),
    );
  }
}
