import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/exports.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class NavigationBarWidget extends StatelessWidget {
  const NavigationBarWidget({
    super.key,
    required this.onSectionTap,
    required this.onMenuTap,
    this.activeIndex = 0,
    this.isScrolled = false,
  });

  final Future<void> Function(int index) onSectionTap;
  final VoidCallback onMenuTap;
  final int activeIndex;
  final bool isScrolled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final themeController = context.watch<ThemeController>();
    final isWide = Responsive.isDesktop(context) || Responsive.isTablet(context);
    final isDesktop = Responsive.isDesktop(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 18 : 12,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: colors.surface.withValues(alpha: isScrolled ? 0.92 : 0.78),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isScrolled ? colors.borderStrong : colors.border,
            ),
            boxShadow: isScrolled
                ? [
                    BoxShadow(
                      color: colors.shadow,
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              LogoWidget(onSectionTap: () => onSectionTap(0)),
              const Spacer(),
              if (isWide) ...[
                RowMenuWidget(
                  activeIndex: activeIndex,
                  onSectionTap: onSectionTap,
                ),
                const Spacer(),
              ],
              if (isDesktop) ...[
                _ResumeNavButton(onTap: _openResume),
                const SizedBox(width: 8),
              ],
              _SquareIconButton(
                tooltip: themeController.isDark
                    ? 'Switch to light mode'
                    : 'Switch to dark mode',
                onTap: themeController.toggle,
                icon: themeController.isDark
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
              ),
              if (!isWide) ...[
                const SizedBox(width: 8),
                _SquareIconButton(
                  tooltip: 'Open navigation menu',
                  onTap: onMenuTap,
                  icon: Icons.menu_rounded,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openResume() async {
    final uri = Uri.parse(Constant.resumeDownloadLink);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _ResumeNavButton extends StatefulWidget {
  const _ResumeNavButton({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_ResumeNavButton> createState() => _ResumeNavButtonState();
}

class _ResumeNavButtonState extends State<_ResumeNavButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: _hovered ? colors.accent : colors.textPrimary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Resume',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 13,
                      color: _hovered ? Colors.white : colors.background,
                    ),
              ),
              const SizedBox(width: 5),
              Icon(
                Icons.north_east_rounded,
                size: 14,
                color: _hovered ? Colors.white : colors.background,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SquareIconButton extends StatefulWidget {
  const _SquareIconButton({
    required this.tooltip,
    required this.onTap,
    required this.icon,
  });

  final String tooltip;
  final VoidCallback onTap;
  final IconData icon;

  @override
  State<_SquareIconButton> createState() => _SquareIconButtonState();
}

class _SquareIconButtonState extends State<_SquareIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _hovered ? colors.surfaceElevated : colors.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _hovered ? colors.borderStrong : colors.border,
              ),
            ),
            child: Icon(
              widget.icon,
              size: 18,
              color: colors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
