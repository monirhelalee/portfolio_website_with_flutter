import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';
import 'package:my_portfolio_flutter/core/utils/section_scroller.dart';
import 'package:my_portfolio_flutter/features/home/view/widgets/exports.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  static const _sectionCount = 5;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  final GlobalKey _navBarKey = GlobalKey();
  final GlobalKey _columnKey = GlobalKey();
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys =
      List.generate(_sectionCount, (_) => GlobalKey());

  // ValueNotifiers isolate scroll updates to only the tiny progress bar & nav,
  // avoiding full-page rebuilds while scrolling.
  final ValueNotifier<int> _activeSection = ValueNotifier<int>(0);
  final ValueNotifier<bool> _isScrolled = ValueNotifier<bool>(false);
  final ValueNotifier<double> _scrollProgress = ValueNotifier<double>(0);

  double _lastCheckedOffset = -100;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _activeSection.dispose();
    _isScrolled.dispose();
    _scrollProgress.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final offset = _scrollController.offset;
    final maxExtent = _scrollController.position.maxScrollExtent;
    final progress = maxExtent > 0 ? (offset / maxExtent).clamp(0.0, 1.0) : 0.0;

    if ((progress - _scrollProgress.value).abs() > 0.005 ||
        progress == 0 ||
        progress == 1) {
      _scrollProgress.value = progress;
    }

    final scrolled = offset > 24;
    if (scrolled != _isScrolled.value) {
      _isScrolled.value = scrolled;
    }

    // Only run RenderBox geometry checks when scrolled meaningfully.
    if ((offset - _lastCheckedOffset).abs() < 32 &&
        offset > 0 &&
        offset < maxExtent - 40) {
      return;
    }
    _lastCheckedOffset = offset;

    final topInset = _topScrollInset() + 90;
    int nextActive = 0;
    for (var i = 0; i < _sectionKeys.length; i++) {
      final sectionOffset = SectionScroller.offsetForKey(
        _sectionKeys[i],
        columnKey: _columnKey,
        topInset: topInset,
      );
      if (sectionOffset != null && offset >= sectionOffset - 16) {
        nextActive = i;
      }
    }

    if (maxExtent > 0 && offset >= maxExtent - 40) {
      nextActive = _sectionCount - 1;
    }

    if (nextActive != _activeSection.value) {
      _activeSection.value = nextActive;
    }
  }

  Future<void> _scrollToSection(int index) async {
    if (!_scrollController.hasClients) return;

    if (index == 0) {
      await _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    await SectionScroller.scrollTo(
      scrollController: _scrollController,
      sectionKey: _sectionKeys[index],
      columnKey: _columnKey,
      topInset: _topScrollInset(),
    );
  }

  double _topScrollInset() {
    final navBarBox =
        _navBarKey.currentContext?.findRenderObject() as RenderBox?;

    if (navBarBox != null && navBarBox.hasSize) {
      final navBottom =
          navBarBox.localToGlobal(Offset(0, navBarBox.size.height)).dy;
      return navBottom + AppSpacing.xs;
    }

    return MediaQuery.paddingOf(context).top + 84;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      key: _scaffoldKey,
      extendBodyBehindAppBar: true,
      endDrawer: ValueListenableBuilder<int>(
        valueListenable: _activeSection,
        builder: (context, activeIndex, _) => ColumnMenuWidget(
          activeIndex: activeIndex,
          onSectionTap: _scrollToSection,
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              key: _columnKey,
              children: [
                RepaintBoundary(
                  child: KeyedSubtree(
                    key: _sectionKeys[0],
                    child: HomeViewWidget(
                      onExploreWork: () => _scrollToSection(3),
                      onContactTap: () => _scrollToSection(4),
                    ),
                  ),
                ),
                RepaintBoundary(
                  child: KeyedSubtree(
                    key: _sectionKeys[1],
                    child: const AboutViewWidget(),
                  ),
                ),
                RepaintBoundary(
                  child: KeyedSubtree(
                    key: _sectionKeys[2],
                    child: const ExperienceViewWidget(),
                  ),
                ),
                RepaintBoundary(
                  child: KeyedSubtree(
                    key: _sectionKeys[3],
                    child: const ProjectViewWidget(),
                  ),
                ),
                RepaintBoundary(
                  child: KeyedSubtree(
                    key: _sectionKeys[4],
                    child: const ContactViewWidget(),
                  ),
                ),
                RepaintBoundary(
                  child: FooterViewWidget(
                    onSectionTap: _scrollToSection,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: RepaintBoundary(
                child: ValueListenableBuilder<double>(
                  valueListenable: _scrollProgress,
                  builder: (context, progress, _) => Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: progress,
                      child: Container(
                        height: 2.5,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              context.colors.accent,
                              context.colors.statusGreen,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.sectionPadding(width),
                  vertical: 14,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: AppSpacing.contentMaxWidth(width),
                    ),
                    child: RepaintBoundary(
                      child: ValueListenableBuilder<int>(
                        valueListenable: _activeSection,
                        builder: (context, activeIndex, _) =>
                            ValueListenableBuilder<bool>(
                          valueListenable: _isScrolled,
                          builder: (context, isScrolled, _) =>
                              NavigationBarWidget(
                            key: _navBarKey,
                            activeIndex: activeIndex,
                            isScrolled: isScrolled,
                            onSectionTap: _scrollToSection,
                            onMenuTap: () =>
                                _scaffoldKey.currentState?.openEndDrawer(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
