import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/model/project_model.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/project_detail_sheet.dart';
import 'package:url_launcher/url_launcher.dart';

class FeaturedProjectCard extends StatefulWidget {
  const FeaturedProjectCard({super.key, required this.project});

  final ProjectItem project;

  @override
  State<FeaturedProjectCard> createState() => _FeaturedProjectCardState();
}

class _FeaturedProjectCardState extends State<FeaturedProjectCard> {
  bool _hovered = false;

  ProjectItem get project => widget.project;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final previewShots = project.screenshots.take(3).toList();

    return MouseRegion(
      cursor: project.hasDetails
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: project.hasDetails
            ? () => showProjectDetail(context, project)
            : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _hovered ? -3 : 0, 0),
          decoration: BoxDecoration(
            color: _hovered ? colors.surfaceElevated : colors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _hovered ? colors.borderStrong : colors.border,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: colors.shadow,
                      blurRadius: 28,
                      offset: const Offset(0, 12),
                    ),
                  ]
                : null,
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (previewShots.isNotEmpty)
                Container(
                  height: 210,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: colors.backgroundSubtle,
                    border: Border(bottom: BorderSide(color: colors.border)),
                  ),
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var i = 0; i < previewShots.length; i++) ...[
                        if (i > 0) const SizedBox(width: 12),
                        Flexible(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            transform: Matrix4.translationValues(
                              0,
                              _hovered ? (i == 1 ? -6 : -2) : (i == 1 ? 0 : 10),
                              0,
                            ),
                            constraints: const BoxConstraints(maxWidth: 118),
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              border: Border.all(color: colors.borderStrong),
                              boxShadow: [
                                BoxShadow(
                                  color: colors.shadow,
                                  blurRadius: 14,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(11),
                              ),
                              child: Image.asset(
                                previewShots[i].imagePath,
                                fit: BoxFit.cover,
                                alignment: Alignment.topCenter,
                                height: 190,
                                width: 118,
                                cacheWidth: 260,
                                errorBuilder: (_, _, _) => Container(
                                  color: colors.surface,
                                  height: 190,
                                  width: 118,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ProjectIcon(project: project, size: 46),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.highlight.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: colors.highlight.withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Text(
                                  'FEATURED',
                                  style: AppTheme.monoStyle(
                                    context,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.8,
                                    color: colors.highlight,
                                  ),
                                ),
                              ),
                              if (project.category != null)
                                _CategoryBadge(label: project.category!),
                            ],
                          ),
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: _hovered ? colors.accent : colors.background,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: _hovered ? colors.accent : colors.border,
                            ),
                          ),
                          child: Icon(
                            Icons.north_east_rounded,
                            size: 16,
                            color: _hovered ? Colors.white : colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      project.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: 20,
                            color: colors.textPrimary,
                          ),
                    ),
                    if (project.shortDescription != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        project.shortDescription!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: colors.textSecondary,
                            ),
                      ),
                    ],
                    if (project.tags.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final tag in project.tags.take(4))
                            _MiniTag(label: tag),
                        ],
                      ),
                    ],
                    const SizedBox(height: 18),
                    Divider(color: colors.border),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        if (project.hasStoreLinks)
                          GestureDetector(
                            onTap: () {},
                            child: ProjectStoreButtons(
                              project: project,
                              compact: true,
                            ),
                          ),
                        const Spacer(),
                        Text(
                          'Case study',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontSize: 13,
                                color: _hovered
                                    ? colors.accent
                                    : colors.textSecondary,
                              ),
                        ),
                        const SizedBox(width: 4),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          curve: Curves.easeOutCubic,
                          transform:
                              Matrix4.translationValues(_hovered ? 3 : 0, 0, 0),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            size: 15,
                            color: _hovered
                                ? colors.accent
                                : colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectCartWidget extends StatefulWidget {
  const ProjectCartWidget({super.key, required this.project});

  final ProjectItem project;

  @override
  State<ProjectCartWidget> createState() => _ProjectCartWidgetState();
}

class _ProjectCartWidgetState extends State<ProjectCartWidget> {
  bool _hovered = false;

  ProjectItem get project => widget.project;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return MouseRegion(
      cursor: project.hasDetails
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: project.hasDetails
            ? () => showProjectDetail(context, project)
            : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
          height: 292,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _hovered ? colors.surfaceElevated : colors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _hovered ? colors.borderStrong : colors.border,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: colors.shadow,
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProjectIcon(project: project, size: 46),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (project.category != null)
                          _CategoryBadge(label: project.category!),
                        if (project.screenshots.isNotEmpty) ...[
                          const SizedBox(height: 5),
                          Text(
                            '${project.screenshots.length} screens',
                            style: AppTheme.monoStyle(
                              context,
                              fontSize: 10.5,
                              color: colors.textMuted,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: _hovered ? colors.accent : colors.background,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _hovered ? colors.accent : colors.border,
                      ),
                    ),
                    child: Icon(
                      Icons.north_east_rounded,
                      size: 14,
                      color: _hovered ? Colors.white : colors.textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                project.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 16.5,
                      color: colors.textPrimary,
                    ),
              ),
              if (project.shortDescription != null) ...[
                const SizedBox(height: 6),
                Text(
                  project.shortDescription!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 13,
                        height: 1.5,
                        color: colors.textSecondary,
                      ),
                ),
              ],
              const Spacer(),
              if (project.tags.isNotEmpty) ...[
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final tag in project.tags.take(3))
                      _MiniTag(label: tag),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              Divider(color: colors.border),
              const SizedBox(height: 10),
              Row(
                children: [
                  if (project.hasStoreLinks)
                    GestureDetector(
                      onTap: () {},
                      child: ProjectStoreButtons(
                        project: project,
                        compact: true,
                      ),
                    )
                  else
                    Text(
                      'Internal / Enterprise',
                      style: AppTheme.monoStyle(
                        context,
                        fontSize: 10.5,
                        color: colors.textMuted,
                      ),
                    ),
                  const Spacer(),
                  Text(
                    'Details',
                    style: AppTheme.monoStyle(
                      context,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: _hovered ? colors.accent : colors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTheme.monoStyle(
          context,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
          color: colors.accent,
        ),
      ),
    );
  }
}

class _MiniTag extends StatelessWidget {
  const _MiniTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: colors.border),
      ),
      child: Text(
        label,
        style: AppTheme.monoStyle(
          context,
          fontSize: 10.5,
          letterSpacing: 0.2,
          color: colors.textMuted,
        ),
      ),
    );
  }
}

class ProjectIcon extends StatelessWidget {
  const ProjectIcon({super.key, required this.project, required this.size});

  final ProjectItem project;
  final double size;

  String get _monogram {
    final words = project.title
        .split(RegExp(r'[\s—\-]+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return 'APP';
    if (words.length == 1) {
      return words.first
          .substring(0, words.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${words[0][0]}${words[1][0]}'.toUpperCase();
  }

  Widget _monogramFallback(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: size,
      height: size,
      color: colors.accentSoft,
      alignment: Alignment.center,
      child: Text(
        _monogram,
        style: AppTheme.monoStyle(
          context,
          fontSize: size * 0.34,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
          color: colors.accent,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radius = size * 0.24;

    Widget content;
    if (project.isAsset) {
      if (project.isSvg) {
        content = SvgPicture.asset(project.iconPath, height: size, width: size);
      } else {
        content = Image.asset(
          project.iconPath,
          height: size,
          width: size,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => _monogramFallback(context),
        );
      }
    } else if (project.isSvg) {
      content = project.isLink
          ? SvgPicture.network(
              project.iconPath,
              height: size,
              width: size,
              placeholderBuilder: (_) => _monogramFallback(context),
              errorBuilder: (_, _, _) => _monogramFallback(context),
            )
          : SvgPicture.asset(project.iconPath, height: size, width: size);
    } else {
      content = Image.network(
        project.iconPath,
        height: size,
        width: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _monogramFallback(context),
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: colors.border),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: content,
      ),
    );
  }
}

class ProjectStoreButtons extends StatelessWidget {
  const ProjectStoreButtons({
    super.key,
    required this.project,
    this.iconSize = 16,
    this.compact = false,
  });

  final ProjectItem project;
  final double iconSize;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        if (project.playStoreLink != null)
          _StoreChip(
            url: project.playStoreLink!,
            label: compact ? 'Play' : 'Google Play',
            icon: Icons.shop_rounded,
            enabled: project.storeLinksEnabled,
          ),
        if (project.appStoreLink != null)
          _StoreChip(
            url: project.appStoreLink!,
            label: compact ? 'iOS' : 'App Store',
            icon: Icons.apple_rounded,
            enabled: project.storeLinksEnabled,
          ),
        if (project.apkLink != null)
          _StoreChip(
            url: project.apkLink!,
            label: 'APK',
            icon: Icons.android_rounded,
          ),
        if (project.webLink != null || project.showWebIcon)
          _StoreChip(
            url: project.webLink,
            label: 'Web',
            icon: Icons.public_rounded,
          ),
      ],
    );
  }
}

class _StoreChip extends StatefulWidget {
  const _StoreChip({
    required this.url,
    required this.label,
    required this.icon,
    this.enabled = true,
  });

  final String? url;
  final String label;
  final IconData icon;
  final bool enabled;

  @override
  State<_StoreChip> createState() => _StoreChipState();
}

class _StoreChipState extends State<_StoreChip> {
  bool _hovered = false;

  bool get _isEnabled =>
      widget.enabled && widget.url != null && widget.url!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Tooltip(
      message: _isEnabled ? 'Open ${widget.label}' : '${widget.label} (private)',
      child: MouseRegion(
        cursor:
            _isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: _isEnabled
              ? () async {
                  final uri = Uri.parse(widget.url!);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                }
              : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: _hovered && _isEnabled
                  ? colors.accentSoft
                  : colors.background,
              borderRadius: BorderRadius.circular(7),
              border: Border.all(
                color: _hovered && _isEnabled
                    ? colors.accent.withValues(alpha: 0.45)
                    : colors.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  widget.icon,
                  size: 13,
                  color: !_isEnabled
                      ? colors.textMuted.withValues(alpha: 0.5)
                      : _hovered
                          ? colors.accent
                          : colors.textSecondary,
                ),
                const SizedBox(width: 5),
                Text(
                  widget.label,
                  style: AppTheme.monoStyle(
                    context,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.2,
                    color: !_isEnabled
                        ? colors.textMuted.withValues(alpha: 0.5)
                        : _hovered
                            ? colors.accent
                            : colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
