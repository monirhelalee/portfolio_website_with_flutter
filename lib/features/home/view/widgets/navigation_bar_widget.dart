import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/exports.dart';
import 'package:provider/provider.dart';

class NavigationBarWidget extends StatelessWidget {
  const NavigationBarWidget({
    super.key,
    required this.onSectionTap,
    required this.onMenuTap,
  });

  final Future<void> Function(int index) onSectionTap;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final themeController = context.watch<ThemeController>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          LogoWidget(onSectionTap: () => onSectionTap(0)),
          const Spacer(),
          if (Responsive.isDesktop(context) || Responsive.isTablet(context))
            RowMenuWidget(onSectionTap: onSectionTap)
          else
            IconButton(
              onPressed: onMenuTap,
              icon: Icon(Icons.menu_rounded, color: colors.textPrimary),
            ),
          const SizedBox(width: 4),
          IconButton(
            tooltip: themeController.isDark
                ? 'Switch to light theme'
                : 'Switch to dark theme',
            onPressed: themeController.toggle,
            icon: Icon(
              themeController.isDark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
