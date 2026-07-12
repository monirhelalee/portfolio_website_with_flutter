import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';

class LogoSectionWidget extends StatelessWidget {
  const LogoSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final logoHeight = Responsive.isMobile(context) ? 160.0 : 200.0;
    final frameSize = logoHeight * 1.15;

    return GlassCardWidget(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: SizedBox(
        width: double.infinity,
        height: frameSize,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: frameSize,
              height: frameSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.photoBlue.withValues(alpha: 0.18),
                    AppColors.photoYellow.withValues(alpha: 0.06),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Image.asset(
              Constant.personalLogo,
              height: logoHeight,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : null,
              colorBlendMode: BlendMode.srcIn,
            ),
          ],
        ),
      ),
    );
  }
}
