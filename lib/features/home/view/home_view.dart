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

  int _activeSection = 0;
  bool _isScrolled = false;
  double _scrollProgress = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final offset = _scrollController.offset;
    final maxExtent = _scrollController.position.maxScrollExtent;
    final progress = maxExtent > 0 ? (offset / maxExtent).clamp(0.0, 1.0) : 0.0;
    final scrolled = offset > 24;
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

    if (scrolled != _isScrolled ||
        nextActive != _activeSection ||
        (progress - _scrollProgress).abs() > 0.004) {
      setState(() {
        _isScrolled = scrolled;
        _activeSection = nextActive;
        _scrollProgress = progress;
      });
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
      endDrawer: ColumnMenuWidget(
        activeIndex: _activeSection,
        onSectionTap: _scrollToSection,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            controller: _scrollController,
            child: Column(
              key: _columnKey,
              children: [
                KeyedSubtree(
                  key: _sectionKeys[0],
                  child: HomeViewWidget(
                    onExploreWork: () => _scrollToSection(3),
                    onContactTap: () => _scrollToSection(4),
                  ),
                ),
                KeyedSubtree(
                  key: _sectionKeys[1],
                  child: const AboutViewWidget(),
                ),
                KeyedSubtree(
                  key: _sectionKeys[2],
                  child: const ExperienceViewWidget(),
                ),
                KeyedSubtree(
                  key: _sectionKeys[3],
                  child: const ProjectViewWidget(),
                ),
                KeyedSubtree(
                  key: _sectionKeys[4],
                  child: const ContactViewWidget(),
                ),
                FooterViewWidget(
                  onSectionTap: _scrollToSection,
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: _scrollProgress,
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
                    child: NavigationBarWidget(
                      key: _navBarKey,
                      activeIndex: _activeSection,
                      isScrolled: _isScrolled,
                      onSectionTap: _scrollToSection,
                      onMenuTap: () =>
                          _scaffoldKey.currentState?.openEndDrawer(),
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
