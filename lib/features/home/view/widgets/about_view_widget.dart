import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/logo_section_widget.dart';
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
      color: colors.background,
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: AppSpacing.xl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSpacing.contentMaxWidth(width)),
          child: Column(
            children: [
              SectionHeaderWidget(
                title: 'About Me',
                subtitle: Constant.aboutMeShort,
              ),
              const SizedBox(height: AppSpacing.xl),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _aboutSide(context)),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(child: _skillsColumn(context)),
                  ],
                )
              else ...[
                _aboutColumn(context),
                const SizedBox(height: AppSpacing.lg),
                const LogoSectionWidget(),
                const SizedBox(height: AppSpacing.lg),
                _skillsColumn(context),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _aboutSide(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _aboutColumn(context),
        const SizedBox(height: AppSpacing.lg),
        const LogoSectionWidget(),
      ],
    );
  }

  Widget _aboutColumn(BuildContext context) {
    final colors = context.colors;

    return GlassCardWidget(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppColors.photoBlue.withValues(alpha: 0.4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.photoBlue.withValues(alpha: 0.15),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(13),
                  child: Image.asset(
                    Constant.profilePortrait,
                    height: 80,
                    width: 80,
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  'Get to know me',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            Constant.aboutMeLong,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Feel free to connect or follow',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: colors.textMuted,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
          const SocialMediaWidget(),
          const SizedBox(height: AppSpacing.md),
          Divider(color: colors.border),
          const SizedBox(height: AppSpacing.md),
          _highlightsGrid(context),
        ],
      ),
    );
  }

  Widget _highlightsGrid(BuildContext context) {
    final colors = context.colors;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 420 ? 2 : 1;
        final itemWidth =
            (constraints.maxWidth - (columns > 1 ? AppSpacing.sm : 0)) /
                columns;

        return Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: Constant.aboutHighlights.map((item) {
            return SizedBox(
              width: itemWidth,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.value,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.photoBlue,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.label,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.textMuted,
                          ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _skillsColumn(BuildContext context) {
    return GlassCardWidget(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Skills',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          const SkillsWidget(),
        ],
      ),
    );
  }
}
