import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/model/experience_model.dart';

class ExperienceViewWidget extends StatelessWidget {
  const ExperienceViewWidget({super.key});

  static final _experiencesFuture = ExperienceRepository.loadExperiences();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final padding = AppSpacing.sectionPadding(width);
    final colors = context.colors;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.backgroundSubtle,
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
              SectionHeaderWidget(
                eyebrow: '02 / Experience',
                title: 'Career progression & roles.',
                subtitle:
                    'Engineering teams and companies I have shipped production software with.',
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: colors.border),
                  ),
                  child: Text(
                    '2018 — PRESENT',
                    style: AppTheme.monoStyle(
                      context,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              FutureBuilder<List<ExperienceItem>>(
                future: _experiencesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Center(
                        child: CircularProgressIndicator(color: colors.accent),
                      ),
                    );
                  }

                  if (snapshot.hasError || !snapshot.hasData) {
                    return Text(
                      'Unable to load experience data.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    );
                  }

                  final items = snapshot.data!;
                  return Column(
                    children: [
                      for (var i = 0; i < items.length; i++)
                        RevealOnScroll(
                          delay: Duration(milliseconds: i * 80),
                          offsetY: 18,
                          child: _TimelineRow(
                            item: items[i],
                            index: i,
                            isLast: i == items.length - 1,
                            sameCompanyAsNext: i < items.length - 1 &&
                                items[i].company == items[i + 1].company,
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.item,
    required this.index,
    required this.isLast,
    required this.sameCompanyAsNext,
  });

  final ExperienceItem item;
  final int index;
  final bool isLast;
  final bool sameCompanyAsNext;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isMobile = Responsive.isMobile(context);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: isMobile ? 28 : 38,
            child: Column(
              children: [
                const SizedBox(height: 26),
                if (item.isCurrent)
                  const _PulsingCurrentDot()
                else
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: colors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colors.borderStrong,
                        width: 2,
                      ),
                    ),
                  ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      margin: const EdgeInsets.only(top: 6),
                      color: sameCompanyAsNext
                          ? colors.accent.withValues(alpha: 0.45)
                          : colors.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
              child: GlassCardWidget(
                padding: EdgeInsets.all(isMobile ? 18 : 22),
                child: isMobile
                    ? _MobileCardBody(item: item, index: index)
                    : _DesktopCardBody(item: item, index: index),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DesktopCardBody extends StatelessWidget {
  const _DesktopCardBody({required this.item, required this.index});

  final ExperienceItem item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 220,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.rangeLabel.toUpperCase(),
                style: AppTheme.monoStyle(
                  context,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                  color: item.isCurrent ? colors.accent : colors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: colors.background,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: colors.border),
                    ),
                    child: Text(
                      item.durationLabel,
                      style: AppTheme.monoStyle(
                        context,
                        fontSize: 11,
                        color: colors.textMuted,
                      ),
                    ),
                  ),
                  if (item.isCurrent) ...[
                    const SizedBox(width: 8),
                    const _CurrentPill(),
                  ],
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 1,
          height: 44,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          color: colors.border,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.role,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                      color: colors.textPrimary,
                    ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.apartment_rounded,
                    size: 15,
                    color: colors.textMuted,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    item.company,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: colors.textSecondary,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Text(
          '0${index + 1}',
          style: AppTheme.monoStyle(
            context,
            fontSize: 12,
            color: colors.textMuted.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

class _MobileCardBody extends StatelessWidget {
  const _MobileCardBody({required this.item, required this.index});

  final ExperienceItem item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              item.rangeLabel.toUpperCase(),
              style: AppTheme.monoStyle(
                context,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: item.isCurrent ? colors.accent : colors.textSecondary,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: colors.background,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: colors.border),
              ),
              child: Text(
                item.durationLabel,
                style: AppTheme.monoStyle(
                  context,
                  fontSize: 10.5,
                  color: colors.textMuted,
                ),
              ),
            ),
            if (item.isCurrent) const _CurrentPill(),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          item.role,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 16,
                color: colors.textPrimary,
              ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(Icons.apartment_rounded, size: 14, color: colors.textMuted),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                item.company,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 13.5,
                      color: colors.textSecondary,
                    ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PulsingCurrentDot extends StatefulWidget {
  const _PulsingCurrentDot();

  @override
  State<_PulsingCurrentDot> createState() => _PulsingCurrentDotState();
}

class _PulsingCurrentDotState extends State<_PulsingCurrentDot>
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
    final color = context.colors.statusGreen;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final glow = 0.25 + _controller.value * 0.45;
          return Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: glow),
                  blurRadius: 6 + _controller.value * 6,
                  spreadRadius: 1 + _controller.value * 2.5,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CurrentPill extends StatelessWidget {
  const _CurrentPill();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.statusGreen.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: colors.statusGreen.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        'CURRENT',
        style: AppTheme.monoStyle(
          context,
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
          color: colors.statusGreen,
        ),
      ),
    );
  }
}
