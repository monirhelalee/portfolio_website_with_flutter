import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';

class RowMenuWidget extends StatelessWidget {
  const RowMenuWidget({
    super.key,
    required this.onSectionTap,
    this.activeIndex = 0,
  });

  final Future<void> Function(int index) onSectionTap;
  final int activeIndex;

  static const items = [
    ('Home', 0),
    ('About', 1),
    ('Experience', 2),
    ('Projects', 3),
    ('Contact', 4),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (title, index) in items) ...[
          _NavItem(
            title: title,
            isActive: activeIndex == index,
            onTap: () => onSectionTap(index),
          ),
          if (index < items.length - 1) const SizedBox(width: 4),
        ],
      ],
    );
  }
}

class _NavItem extends StatefulWidget {
  const _NavItem({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  final String title;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final highlighted = widget.isActive || _hovered;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            color: widget.isActive
                ? colors.surfaceElevated
                : _hovered
                    ? colors.background
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: widget.isActive ? colors.border : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.isActive) ...[
                Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: colors.accent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 7),
              ],
              Text(
                widget.title,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 13.5,
                      fontWeight:
                          widget.isActive ? FontWeight.w600 : FontWeight.w500,
                      color:
                          highlighted ? colors.textPrimary : colors.textSecondary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
