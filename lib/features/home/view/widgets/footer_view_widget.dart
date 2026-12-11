import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/logo_widget.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/row_menu_widget.dart';

class FooterViewWidget extends StatelessWidget {
  const FooterViewWidget({
    super.key,
    this.onSectionTap,
  });

  final Future<void> Function(int index)? onSectionTap;

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    final width = MediaQuery.sizeOf(context).width;
    final padding = AppSpacing.sectionPadding(width);
    final colors = context.colors;
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: colors.border),
        ),
        color: colors.background,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSpacing.contentMaxWidth(width)),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        LogoWidget(
                          onSectionTap: () => onSectionTap?.call(0),
                        ),
                        const Spacer(),
                        _BackToTopButton(
                          onTap: () => onSectionTap?.call(0),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '© $year ${Constant.legalName}. Built with Flutter.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.textMuted,
                          ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    LogoWidget(
                      onSectionTap: () => onSectionTap?.call(0),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: Wrap(
                        spacing: 18,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          for (final (title, index) in RowMenuWidget.items)
                            InkWell(
                              onTap: () => onSectionTap?.call(index),
                              borderRadius: BorderRadius.circular(6),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 4,
                                ),
                                child: Text(
                                  title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: colors.textSecondary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    Text(
                      '© $year ${Constant.legalName}',
                      style: AppTheme.monoStyle(
                        context,
                        fontSize: 11,
                        color: colors.textMuted,
                      ),
                    ),
                    const SizedBox(width: 14),
                    _BackToTopButton(
                      onTap: () => onSectionTap?.call(0),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _BackToTopButton extends StatefulWidget {
  const _BackToTopButton({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_BackToTopButton> createState() => _BackToTopButtonState();
}

class _BackToTopButtonState extends State<_BackToTopButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: _hovered ? colors.surfaceElevated : colors.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _hovered ? colors.borderStrong : colors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'TOP',
                style: AppTheme.monoStyle(
                  context,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: _hovered ? colors.textPrimary : colors.textSecondary,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.arrow_upward_rounded,
                size: 13,
                color: _hovered ? colors.textPrimary : colors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
