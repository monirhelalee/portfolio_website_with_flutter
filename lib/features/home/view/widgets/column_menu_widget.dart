import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/row_menu_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class ColumnMenuWidget extends StatelessWidget {
  const ColumnMenuWidget({
    super.key,
    required this.onSectionTap,
    this.activeIndex = 0,
  });

  final Future<void> Function(int index) onSectionTap;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Drawer(
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'NAVIGATION',
                    style: AppTheme.monoStyle(
                      context,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                      color: colors.textMuted,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close_rounded, color: colors.textPrimary),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Divider(color: colors.border),
              const SizedBox(height: AppSpacing.sm),
              for (final (title, index) in RowMenuWidget.items) ...[
                _DrawerNavTile(
                  indexLabel: '0$index',
                  title: title,
                  isActive: activeIndex == index,
                  onTap: () async {
                    Navigator.pop(context);
                    await Future<void>.delayed(
                      const Duration(milliseconds: 260),
                    );
                    await onSectionTap(index);
                  },
                ),
                const SizedBox(height: 6),
              ],
              const Spacer(),
              Divider(color: colors.border),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _openResume,
                  icon: const Icon(Icons.download_rounded, size: 18),
                  label: const Text('Download Resume'),
                ),
              ),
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

class _DrawerNavTile extends StatelessWidget {
  const _DrawerNavTile({
    required this.indexLabel,
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  final String indexLabel;
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? colors.surfaceElevated : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive ? colors.border : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Text(
              indexLabel,
              style: AppTheme.monoStyle(
                context,
                fontSize: 11,
                color: isActive ? colors.accent : colors.textMuted,
              ),
            ),
            const SizedBox(width: 14),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: isActive ? colors.textPrimary : colors.textSecondary,
                  ),
            ),
            const Spacer(),
            if (isActive)
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: colors.accent,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
