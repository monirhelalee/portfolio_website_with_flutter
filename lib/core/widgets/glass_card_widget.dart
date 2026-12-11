import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/theme/app_colors.dart';

/// Editorial bento card with crisp 1px border and refined hover state.
class GlassCardWidget extends StatefulWidget {
  const GlassCardWidget({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = 16,
    this.onTap,
    this.backgroundColor,
    this.hoverLift = false,
  });

  final Widget child;
  final EdgeInsets padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final bool hoverLift;

  @override
  State<GlassCardWidget> createState() => _GlassCardWidgetState();
}

class _GlassCardWidgetState extends State<GlassCardWidget> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final interactive = widget.onTap != null;
    final shouldElevate = _hovered && (interactive || widget.hoverLift);

    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(0, shouldElevate ? -2 : 0, 0),
      padding: widget.padding,
      decoration: BoxDecoration(
        color: shouldElevate
            ? colors.surfaceElevated
            : (widget.backgroundColor ?? colors.surface),
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: _hovered ? colors.borderStrong : colors.border,
          width: 1,
        ),
        boxShadow: shouldElevate
            ? [
                BoxShadow(
                  color: colors.shadow,
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: widget.child,
    );

    if (!interactive) {
      return MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: card,
      );
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: card,
      ),
    );
  }
}
