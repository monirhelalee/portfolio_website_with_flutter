import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/features/home/model/project_model.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/exports.dart';

class ProjectViewWidget extends StatefulWidget {
  const ProjectViewWidget({super.key});

  @override
  State<ProjectViewWidget> createState() => _ProjectViewWidgetState();
}

class _ProjectViewWidgetState extends State<ProjectViewWidget> {
  static final _projectsFuture = ProjectRepository.loadProjects();

  static const _filters = <({String label, Set<String>? categories})>[
    (label: 'All', categories: null),
    (label: 'Featured', categories: null),
    (
      label: 'Fintech & Business',
      categories: {
        'Fintech',
        'HR & Payroll',
        'Marine SaaS',
        'Pharmacy Management',
      },
    ),
    (
      label: 'EdTech & Career',
      categories: {'EdTech', 'Job Platform'},
    ),
    (
      label: 'Lifestyle & Media',
      categories: {
        'Books & Reference',
        'Islamic Lifestyle',
        'Islamic Education',
        'Media & Entertainment',
      },
    ),
    (
      label: 'Tools & AgriTech',
      categories: {'Productivity', 'AgriTech'},
    ),
  ];

  String _selectedFilter = 'All';

  List<ProjectItem> _filterProjects(List<ProjectItem> all, String label) {
    if (label == 'All') return all;
    if (label == 'Featured') {
      return all.where((p) => p.featured).toList();
    }
    final bucket = _filters.firstWhere((f) => f.label == label).categories;
    if (bucket == null) return all;
    return all.where((p) => bucket.contains(p.category)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final padding = AppSpacing.sectionPadding(width);
    final colors = context.colors;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.background,
        border: Border(
          bottom: BorderSide(color: colors.border),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: AppSpacing.xl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSpacing.contentMaxWidth(width)),
          child: FutureBuilder<List<ProjectItem>>(
            future: _projectsFuture,
            builder: (context, snapshot) {
              final allProjects = snapshot.data ?? const <ProjectItem>[];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeaderWidget(
                    eyebrow: '03 / Selected Work',
                    title: 'Shipped apps & case studies.',
                    subtitle:
                        'Production mobile and web applications delivered across fintech, SaaS, edtech, and consumer markets. Select any project to inspect screens and details.',
                    trailing: allProjects.isNotEmpty
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: colors.surface,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: colors.border),
                            ),
                            child: Text(
                              '${allProjects.length} PRODUCTION APPS',
                              style: AppTheme.monoStyle(
                                context,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.0,
                                color: colors.textSecondary,
                              ),
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Center(
                        child: CircularProgressIndicator(color: colors.accent),
                      ),
                    )
                  else if (snapshot.hasError || !snapshot.hasData)
                    Text(
                      'Unable to load projects.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    )
                  else ...[
                    _FilterBar(
                      filters: _filters,
                      selected: _selectedFilter,
                      countFor: (label) =>
                          _filterProjects(allProjects, label).length,
                      onSelect: (label) =>
                          setState(() => _selectedFilter = label),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 280),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, animation) {
                        final slide = Tween<Offset>(
                          begin: const Offset(0, 0.02),
                          end: Offset.zero,
                        ).animate(animation);
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(position: slide, child: child),
                        );
                      },
                      child: KeyedSubtree(
                        key: ValueKey(_selectedFilter),
                        child: _ProjectsContent(
                          allProjects: allProjects,
                          filteredProjects:
                              _filterProjects(allProjects, _selectedFilter),
                          selectedFilter: _selectedFilter,
                        ),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.filters,
    required this.selected,
    required this.countFor,
    required this.onSelect,
  });

  final List<({String label, Set<String>? categories})> filters;
  final String selected;
  final int Function(String label) countFor;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final filter in filters)
          _FilterPill(
            label: filter.label,
            count: countFor(filter.label),
            isSelected: selected == filter.label,
            onTap: () => onSelect(filter.label),
          ),
      ],
    );
  }
}

class _FilterPill extends StatefulWidget {
  const _FilterPill({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_FilterPill> createState() => _FilterPillState();
}

class _FilterPillState extends State<_FilterPill> {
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
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? colors.textPrimary
                : _hovered
                    ? colors.surfaceElevated
                    : colors.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.isSelected
                  ? colors.textPrimary
                  : _hovered
                      ? colors.borderStrong
                      : colors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 13,
                      fontWeight:
                          widget.isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: widget.isSelected
                          ? colors.background
                          : colors.textSecondary,
                    ),
              ),
              const SizedBox(width: 7),
              Text(
                '${widget.count}',
                style: AppTheme.monoStyle(
                  context,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: widget.isSelected
                      ? colors.background.withValues(alpha: 0.72)
                      : colors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectsContent extends StatelessWidget {
  const _ProjectsContent({
    required this.allProjects,
    required this.filteredProjects,
    required this.selectedFilter,
  });

  final List<ProjectItem> allProjects;
  final List<ProjectItem> filteredProjects;
  final String selectedFilter;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    if (selectedFilter == 'All') {
      final featured = allProjects.where((p) => p.featured).toList();
      final others = allProjects.where((p) => !p.featured).toList();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (featured.isNotEmpty) ...[
            _FeaturedGrid(projects: featured),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Text(
                  'MORE PRODUCTION APPS',
                  style: AppTheme.monoStyle(
                    context,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.3,
                    color: colors.textMuted,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(child: Divider(color: colors.border)),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          _ProjectGrid(projects: others),
        ],
      );
    }

    if (selectedFilter == 'Featured') {
      return _FeaturedGrid(
        projects: filteredProjects,
        animateImmediately: true,
      );
    }

    return _ProjectGrid(
      projects: filteredProjects,
      animateImmediately: true,
    );
  }
}

class _FeaturedGrid extends StatelessWidget {
  const _FeaturedGrid({
    required this.projects,
    this.animateImmediately = false,
  });

  final List<ProjectItem> projects;
  final bool animateImmediately;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = AppSpacing.sm;
        final twoCols = constraints.maxWidth >= 820;
        final itemWidth =
            twoCols ? (constraints.maxWidth - gap) / 2 : constraints.maxWidth;

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (var i = 0; i < projects.length; i++)
              SizedBox(
                width: itemWidth,
                child: RevealOnScroll(
                  delay: Duration(milliseconds: i * 90),
                  offsetY: 20,
                  animateImmediately: animateImmediately,
                  child: FeaturedProjectCard(project: projects[i]),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ProjectGrid extends StatelessWidget {
  const _ProjectGrid({
    required this.projects,
    this.animateImmediately = false,
  });

  final List<ProjectItem> projects;
  final bool animateImmediately;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = AppSpacing.sm;
        final columns = constraints.maxWidth >= 960
            ? 3
            : constraints.maxWidth >= 600
                ? 2
                : 1;
        final cardWidth =
            (constraints.maxWidth - (gap * (columns - 1))) / columns;

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (var i = 0; i < projects.length; i++)
              SizedBox(
                width: cardWidth,
                child: RevealOnScroll(
                  delay: Duration(milliseconds: (i % columns) * 70),
                  offsetY: 18,
                  animateImmediately: animateImmediately,
                  child: ProjectCartWidget(project: projects[i]),
                ),
              ),
          ],
        );
      },
    );
  }
}
