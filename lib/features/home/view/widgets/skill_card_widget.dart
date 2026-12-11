import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';

class SkillCartWidget extends StatefulWidget {
  const SkillCartWidget({
    super.key,
    required this.iconPath,
    required this.title,
    this.isSvg = true,
    this.isLink = true,
    this.isAsset = false,
    this.tintInDark = false,
    this.customIcon,
  });

  final String iconPath;
  final String title;
  final bool isSvg;
  final bool isLink;
  final bool isAsset;
  final bool tintInDark;
  final Widget? customIcon;

  @override
  State<SkillCartWidget> createState() => _SkillCartWidgetState();
}

class _SkillCartWidgetState extends State<SkillCartWidget> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -1.5 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: _hovered ? colors.surfaceElevated : colors.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: _hovered ? colors.borderStrong : colors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildIcon(context, 18),
            const SizedBox(width: 8),
            Text(
              widget.title,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: _hovered ? colors.textPrimary : colors.textSecondary,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context, double size) {
    if (widget.customIcon != null) {
      return SizedBox(width: size, height: size, child: widget.customIcon);
    }

    final fallback = Icon(
      Icons.code_rounded,
      size: size - 2,
      color: context.colors.textMuted,
    );

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tintColor = widget.tintInDark && isDark
        ? context.colors.textPrimary
        : null;
    final blendMode = tintColor != null ? BlendMode.srcIn : null;

    if (widget.isAsset) {
      return Image.asset(
        widget.iconPath,
        height: size,
        width: size,
        fit: BoxFit.contain,
        color: tintColor,
        colorBlendMode: blendMode,
        errorBuilder: (_, _, _) => fallback,
      );
    }

    if (widget.isSvg) {
      return widget.isLink
          ? SvgPicture.network(
              widget.iconPath,
              height: size,
              width: size,
              placeholderBuilder: (_) => fallback,
              errorBuilder: (_, _, _) => fallback,
            )
          : SvgPicture.asset(
              widget.iconPath,
              height: size,
              width: size,
            );
    }

    return Image.network(
      widget.iconPath,
      height: size,
      width: size,
      fit: BoxFit.contain,
      color: tintColor,
      colorBlendMode: blendMode,
      errorBuilder: (_, _, _) => fallback,
    );
  }
}
