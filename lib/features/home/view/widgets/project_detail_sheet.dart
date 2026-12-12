import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/model/project_model.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/project_card_widget.dart';

void showProjectDetail(BuildContext context, ProjectItem project) {
  if (Responsive.isMobile(context)) {
    _showBottomSheet(context, project);
  } else {
    _showDialog(context, project);
  }
}

void _showBottomSheet(BuildContext context, ProjectItem project) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.colors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.8,
      minChildSize: 0.45,
      maxChildSize: 0.94,
      builder: (_, scrollController) => _ProjectDetailContent(
        project: project,
        scrollController: scrollController,
      ),
    ),
  );
}

void _showDialog(BuildContext context, ProjectItem project) {
  final colors = context.colors;

  showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Project details',
    barrierColor: Colors.black.withValues(alpha: 0.65),
    transitionDuration: const Duration(milliseconds: 240),
    transitionBuilder: (context, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
    pageBuilder: (context, _, _) => Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: project.screenshots.isNotEmpty ? 880 : 620,
          maxHeight: 860,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: colors.borderStrong),
            boxShadow: [
              BoxShadow(
                color: colors.shadow,
                blurRadius: 40,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: _ProjectDetailContent(project: project),
        ),
      ),
    ),
  );
}

class _ProjectDetailContent extends StatelessWidget {
  const _ProjectDetailContent({
    required this.project,
    this.scrollController,
  });

  final ProjectItem project;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isMobile = Responsive.isMobile(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (scrollController != null) _buildDragHandle(colors),
        Padding(
          padding: EdgeInsets.fromLTRB(
            isMobile ? 20 : 28,
            scrollController != null ? 4 : 24,
            isMobile ? 16 : 24,
            18,
          ),
          child: _buildHeader(context, colors),
        ),
        Divider(color: colors.border),
        Flexible(
          child: SingleChildScrollView(
            controller: scrollController,
            padding: EdgeInsets.all(isMobile ? 20 : 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (project.description != null) ...[
                  const _SectionLabel(label: 'OVERVIEW'),
                  const SizedBox(height: 8),
                  Text(
                    project.description!,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: colors.textSecondary,
                        ),
                  ),
                ],
                if (project.contribution != null) ...[
                  const SizedBox(height: 22),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colors.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border(
                        left: BorderSide(color: colors.accent, width: 3),
                        top: BorderSide(color: colors.border),
                        right: BorderSide(color: colors.border),
                        bottom: BorderSide(color: colors.border),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _SectionLabel(label: 'MY CONTRIBUTION'),
                        const SizedBox(height: 6),
                        Text(
                          project.contribution!,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: colors.textPrimary,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (project.screenshots.isNotEmpty) ...[
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      const _SectionLabel(label: 'SCREENSHOTS'),
                      const SizedBox(width: 10),
                      Text(
                        '${project.screenshots.length} · click any screen to expand',
                        style: AppTheme.monoStyle(
                          context,
                          fontSize: 10.5,
                          color: colors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _ProjectScreenshotsGallery(
                    screenshots: project.screenshots,
                    wide: project.wideScreenshots,
                  ),
                ],
                if (project.features.isNotEmpty) ...[
                  const SizedBox(height: 26),
                  const _SectionLabel(label: 'KEY FEATURES'),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const gap = 10.0;
                      final twoCols = constraints.maxWidth >= 560;
                      final tileWidth = twoCols
                          ? (constraints.maxWidth - gap) / 2
                          : constraints.maxWidth;

                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: [
                          for (final feature in project.features)
                            SizedBox(
                              width: tileWidth,
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: colors.background,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: colors.border),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      feature.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontSize: 13.5,
                                            color: colors.textPrimary,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      feature.description,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            fontSize: 12.5,
                                            color: colors.textSecondary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ],
                if (project.highlights.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _SectionLabel(label: project.highlightsTitle.toUpperCase()),
                  const SizedBox(height: 10),
                  ...project.highlights.map(
                    (highlight) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 7, right: 10),
                            child: Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                color: colors.accent,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              highlight,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (project.tags.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  const _SectionLabel(label: 'TECH & TAGS'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final tag in project.tags) _TagChip(label: tag),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
        if (project.hasStoreLinks) ...[
          Divider(color: colors.border),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 28,
              vertical: 14,
            ),
            child: Row(
              children: [
                Text(
                  'AVAILABLE ON',
                  style: AppTheme.monoStyle(
                    context,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.0,
                    color: colors.textMuted,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ProjectStoreButtons(project: project),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDragHandle(AppColors colors) {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        margin: const EdgeInsets.only(top: 12, bottom: 8),
        decoration: BoxDecoration(
          color: colors.borderStrong,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppColors colors) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProjectIcon(project: project, size: 54),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  if (project.featured)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: colors.highlight.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'FEATURED',
                        style: AppTheme.monoStyle(
                          context,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: colors.highlight,
                        ),
                      ),
                    ),
                  if (project.category != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: colors.accentSoft,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        project.category!,
                        style: AppTheme.monoStyle(
                          context,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: colors.accent,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                project.title,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 22,
                    ),
              ),
              if (project.shortDescription != null) ...[
                const SizedBox(height: 4),
                Text(
                  project.shortDescription!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.textMuted,
                      ),
                ),
              ],
            ],
          ),
        ),
        if (scrollController == null)
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            tooltip: 'Close',
            icon: Icon(Icons.close_rounded, color: colors.textSecondary),
          ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: AppTheme.monoStyle(
        context,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
        color: context.colors.textMuted,
      ),
    );
  }
}

class _ProjectScreenshotsGallery extends StatefulWidget {
  const _ProjectScreenshotsGallery({
    required this.screenshots,
    required this.wide,
  });

  final List<ProjectScreenshot> screenshots;
  final bool wide;

  @override
  State<_ProjectScreenshotsGallery> createState() =>
      _ProjectScreenshotsGalleryState();
}

class _ProjectScreenshotsGalleryState
    extends State<_ProjectScreenshotsGallery> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _scrollBy(double delta) {
    if (!_controller.hasClients) return;
    final target = (_controller.offset + delta)
        .clamp(0.0, _controller.position.maxScrollExtent);
    _controller.animateTo(
      target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final imageWidth = widget.wide ? 320.0 : 168.0;
    final imageHeight = widget.wide ? 200.0 : 340.0;

    return Column(
      children: [
        SizedBox(
          height: imageHeight + 42,
          child: ListView.separated(
            controller: _controller,
            scrollDirection: Axis.horizontal,
            itemCount: widget.screenshots.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final screenshot = widget.screenshots[index];
              return _ScreenshotTile(
                screenshot: screenshot,
                width: imageWidth,
                height: imageHeight,
                onTap: () => _openLightbox(context, index),
              );
            },
          ),
        ),
        if (!Responsive.isMobile(context) && widget.screenshots.length > 3) ...[
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _GalleryArrowButton(
                icon: Icons.chevron_left_rounded,
                onTap: () => _scrollBy(-(imageWidth + 12) * 2),
                colors: colors,
              ),
              const SizedBox(width: 6),
              _GalleryArrowButton(
                icon: Icons.chevron_right_rounded,
                onTap: () => _scrollBy((imageWidth + 12) * 2),
                colors: colors,
              ),
            ],
          ),
        ],
      ],
    );
  }

  void _openLightbox(BuildContext context, int initialIndex) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.85),
      builder: (_) => _ScreenshotLightbox(
        screenshots: widget.screenshots,
        initialIndex: initialIndex,
      ),
    );
  }
}

class _ScreenshotTile extends StatefulWidget {
  const _ScreenshotTile({
    required this.screenshot,
    required this.width,
    required this.height,
    required this.onTap,
  });

  final ProjectScreenshot screenshot;
  final double width;
  final double height;
  final VoidCallback onTap;

  @override
  State<_ScreenshotTile> createState() => _ScreenshotTileState();
}

class _ScreenshotTileState extends State<_ScreenshotTile> {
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
        child: SizedBox(
          width: widget.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: widget.width,
                height: widget.height,
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _hovered ? colors.accent : colors.border,
                    width: _hovered ? 1.5 : 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(11),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        widget.screenshot.imagePath,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                        cacheWidth: widget.width >= 300 ? 640 : 360,
                        errorBuilder: (_, _, _) => Center(
                          child: Icon(
                            Icons.image_outlined,
                            color: colors.textMuted,
                          ),
                        ),
                      ),
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 140),
                        opacity: _hovered ? 1 : 0,
                        child: Container(
                          color: Colors.black.withValues(alpha: 0.25),
                          alignment: Alignment.center,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.72),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.zoom_in_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.screenshot.caption,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colors.textSecondary,
                      height: 1.3,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GalleryArrowButton extends StatelessWidget {
  const _GalleryArrowButton({
    required this.icon,
    required this.onTap,
    required this.colors,
  });

  final IconData icon;
  final VoidCallback onTap;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: colors.border),
        ),
        child: Icon(icon, size: 18, color: colors.textPrimary),
      ),
    );
  }
}

class _ScreenshotLightbox extends StatefulWidget {
  const _ScreenshotLightbox({
    required this.screenshots,
    required this.initialIndex,
  });

  final List<ProjectScreenshot> screenshots;
  final int initialIndex;

  @override
  State<_ScreenshotLightbox> createState() => _ScreenshotLightboxState();
}

class _ScreenshotLightboxState extends State<_ScreenshotLightbox> {
  late int _index = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    final current = widget.screenshots[_index];
    final size = MediaQuery.sizeOf(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: size.width * 0.9,
          maxHeight: size.height * 0.9,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_index + 1} / ${widget.screenshots.length}  ·  ${current.caption}',
                  style: AppTheme.monoStyle(
                    context,
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Flexible(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.screenshots.length > 1)
                    IconButton(
                      onPressed: () => setState(() {
                        _index = (_index - 1 + widget.screenshots.length) %
                            widget.screenshots.length;
                      }),
                      icon: const Icon(
                        Icons.chevron_left_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  Flexible(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        current.imagePath,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  if (widget.screenshots.length > 1)
                    IconButton(
                      onPressed: () => setState(() {
                        _index = (_index + 1) % widget.screenshots.length;
                      }),
                      icon: const Icon(
                        Icons.chevron_right_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: colors.border),
      ),
      child: Text(
        label,
        style: AppTheme.monoStyle(
          context,
          fontSize: 11,
          color: colors.textSecondary,
        ),
      ),
    );
  }
}
