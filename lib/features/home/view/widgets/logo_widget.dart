import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key, required this.onSectionTap});

  final VoidCallback onSectionTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onSectionTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 34,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: colors.background,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colors.border),
              ),
              child: Image.asset(
                Constant.personalLogo,
                fit: BoxFit.contain,
                color: isDark ? colors.textPrimary : colors.textPrimary,
                colorBlendMode: BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  Constant.fullName,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                        color: colors.textPrimary,
                      ),
                ),
                Text(
                  'SOFTWARE ENGINEER',
                  style: AppTheme.monoStyle(
                    context,
                    fontSize: 9.5,
                    letterSpacing: 1.0,
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
