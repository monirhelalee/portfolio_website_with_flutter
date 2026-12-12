import 'dart:async';

import 'package:flutter/material.dart';

/// Smoothly reveals its [child] with a subtle fade + vertical slide once it
/// enters the viewport (with optional stagger [delay]).
///
/// Throttles scroll visibility checks so dozens of instances never cause
/// per-pixel RenderBox layout walks on mobile browsers.
class RevealOnScroll extends StatefulWidget {
  const RevealOnScroll({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 520),
    this.offsetY = 18,
    this.animateImmediately = false,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;
  final bool animateImmediately;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _opacity = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.0, 0.85, curve: Curves.easeOut),
  );
  late final Animation<double> _slide = Tween<double>(
    begin: widget.offsetY,
    end: 0,
  ).animate(
    CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ),
  );

  ScrollPosition? _scrollPosition;
  Timer? _delayTimer;
  bool _triggered = false;
  double _lastScrollOffset = -1000;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _attachAndCheck());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _attachScrollListener();
  }

  void _attachScrollListener() {
    final newPosition = Scrollable.maybeOf(context)?.position;
    if (newPosition == _scrollPosition) return;
    _scrollPosition?.removeListener(_onScroll);
    _scrollPosition?.isScrollingNotifier.removeListener(_onScrollStateChanged);
    _scrollPosition = newPosition;
    if (!_triggered) {
      _scrollPosition?.addListener(_onScroll);
      _scrollPosition?.isScrollingNotifier.addListener(_onScrollStateChanged);
    }
  }

  void _attachAndCheck() {
    if (!mounted || _triggered) return;
    if (widget.animateImmediately) {
      _triggerReveal();
      return;
    }
    _attachScrollListener();
    _checkVisibility();
  }

  void _onScroll() {
    if (_triggered || _scrollPosition == null) return;
    final current = _scrollPosition!.pixels;
    if ((current - _lastScrollOffset).abs() < 48) return;
    _lastScrollOffset = current;
    _checkVisibility();
  }

  void _onScrollStateChanged() {
    if (_triggered || _scrollPosition == null) return;
    if (!_scrollPosition!.isScrollingNotifier.value) {
      _checkVisibility();
    }
  }

  void _checkVisibility() {
    if (!mounted || _triggered) return;

    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final topY = renderObject.localToGlobal(Offset.zero).dy;
    final viewportHeight = MediaQuery.sizeOf(context).height;

    if (topY <= viewportHeight * 1.04) {
      _triggerReveal();
    }
  }

  void _triggerReveal() {
    if (_triggered) return;
    _triggered = true;
    _scrollPosition?.removeListener(_onScroll);
    _scrollPosition?.isScrollingNotifier.removeListener(_onScrollStateChanged);

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _scrollPosition?.removeListener(_onScroll);
    _scrollPosition?.isScrollingNotifier.removeListener(_onScrollStateChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        if (_controller.isCompleted) {
          return child!;
        }
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: Offset(0, _slide.value),
            child: child,
          ),
        );
      },
    );
  }
}

/// Animates leading integer values (like "5+", "15+", "5+ yrs") from 0 up to
/// their target number when revealed in the viewport.
class AnimatedMetricValue extends StatefulWidget {
  const AnimatedMetricValue({
    super.key,
    required this.text,
    this.style,
    this.duration = const Duration(milliseconds: 900),
  });

  final String text;
  final TextStyle? style;
  final Duration duration;

  @override
  State<AnimatedMetricValue> createState() => _AnimatedMetricValueState();
}

class _AnimatedMetricValueState extends State<AnimatedMetricValue>
    with SingleTickerProviderStateMixin {
  static final _leadingIntPattern = RegExp(r'^(\d+)(.*)$');

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );

  ScrollPosition? _scrollPosition;
  bool _started = false;
  double _lastScrollOffset = -1000;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newPos = Scrollable.maybeOf(context)?.position;
    if (newPos != _scrollPosition) {
      _scrollPosition?.removeListener(_onScroll);
      _scrollPosition = newPos;
      if (!_started) {
        _scrollPosition?.addListener(_onScroll);
      }
    }
  }

  void _onScroll() {
    if (_started || _scrollPosition == null) return;
    final current = _scrollPosition!.pixels;
    if ((current - _lastScrollOffset).abs() < 48) return;
    _lastScrollOffset = current;
    _checkVisibility();
  }

  void _checkVisibility() {
    if (!mounted || _started) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;

    final topY = box.localToGlobal(Offset.zero).dy;
    if (topY <= MediaQuery.sizeOf(context).height * 0.98) {
      _started = true;
      _scrollPosition?.removeListener(_onScroll);
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _scrollPosition?.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final match = _leadingIntPattern.firstMatch(widget.text);
    if (match == null) {
      return Text(widget.text, style: widget.style);
    }

    final target = int.parse(match.group(1)!);
    final suffix = match.group(2)!;

    return AnimatedBuilder(
      animation: _curve,
      builder: (context, _) {
        final current = (target * _curve.value).round();
        return Text(
          '$current$suffix',
          style: widget.style?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        );
      },
    );
  }
}
