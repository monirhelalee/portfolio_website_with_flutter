import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/responsive.dart';
import 'package:my_portfolio_flutter/core/theme/app_colors.dart';
import 'package:my_portfolio_flutter/core/theme/app_theme.dart';
import 'package:my_portfolio_flutter/core/widgets/reveal_on_scroll.dart';

class SectionHeaderWidget extends StatelessWidget {
  const SectionHeaderWidget({
    super.key,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final isMobile = Responsive.isMobile(context);

    final headingColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (eyebrow != null) ...[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 18,
                height: 1.5,
                color: colors.accent,
              ),
              const SizedBox(width: 10),
              Text(
                eyebrow!.toUpperCase(),
                style: AppTheme.monoStyle(
                  context,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: colors.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        Text(
          title,
          style: theme.textTheme.headlineLarge?.copyWith(
            fontSize: isMobile ? 28 : 38,
            color: colors.textPrimary,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 580),
            child: Text(
              subtitle!,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: isMobile ? 15 : 16,
                color: colors.textSecondary,
              ),
            ),
          ),
        ],
      ],
    );

    final content = trailing == null
        ? SizedBox(width: double.infinity, child: headingColumn)
        : isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  headingColumn,
                  const SizedBox(height: 16),
                  trailing!,
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(child: headingColumn),
                  const SizedBox(width: 24),
                  trailing!,
                ],
              );

    return RevealOnScroll(
      offsetY: 16,
      child: content,
    );
  }
}
