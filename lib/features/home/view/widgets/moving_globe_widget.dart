import 'dart:math' as math;
import 'dart:ui' show PointMode;

import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';

class MovingGlobeCard extends StatefulWidget {
  const MovingGlobeCard({super.key});

  @override
  State<MovingGlobeCard> createState() => _MovingGlobeCardState();
}

class _MovingGlobeCardState extends State<MovingGlobeCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 26),
  )..repeat();

  double _dragLongitudeOffset = 0;
  double _dragPitchOffset = 0;
  bool _isDragging = false;
  ScrollPosition? _scrollPosition;

  // Start facing Asia / Dhaka (90.4°E) with a subtle axial tilt (~16°).
  static const double _initialLonRad = -math.pi * 0.42;
  static const double _baseTiltRad = 0.28;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newPos = Scrollable.maybeOf(context)?.position;
    if (newPos != _scrollPosition) {
      _scrollPosition?.isScrollingNotifier.removeListener(_handleScrollState);
      _scrollPosition = newPos;
      _scrollPosition?.isScrollingNotifier.addListener(_handleScrollState);
    }
  }

  void _handleScrollState() {
    if (!mounted || _scrollPosition == null) return;
    if (_scrollPosition!.isScrollingNotifier.value) {
      if (_controller.isAnimating) _controller.stop(canceled: false);
    } else {
      if (!_controller.isAnimating) _controller.repeat();
    }
  }

  @override
  void dispose() {
    _scrollPosition?.isScrollingNotifier.removeListener(_handleScrollState);
    _controller.dispose();
    super.dispose();
  }

  void _resetOrientation() {
    setState(() {
      _dragLongitudeOffset = 0;
      _dragPitchOffset = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isMobile = Responsive.isMobile(context);
    const globeSize = 184.0;

    return GlassCardWidget(
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          MouseRegion(
            cursor: _isDragging
                ? SystemMouseCursors.grabbing
                : SystemMouseCursors.grab,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onDoubleTap: _resetOrientation,
              onPanStart: isMobile
                  ? null
                  : (_) => setState(() => _isDragging = true),
              onPanUpdate: isMobile
                  ? null
                  : (details) {
                      setState(() {
                        final currentTilt = _baseTiltRad + _dragPitchOffset;
                        final lonDir = math.cos(currentTilt) >= 0 ? 1.0 : -1.0;
                        _dragLongitudeOffset +=
                            details.delta.dx * 0.012 * lonDir;
                        _dragPitchOffset -= details.delta.dy * 0.012;
                      });
                    },
              onPanEnd: isMobile
                  ? null
                  : (_) => setState(() => _isDragging = false),
              onPanCancel: isMobile
                  ? null
                  : () => setState(() => _isDragging = false),
              onHorizontalDragStart: isMobile
                  ? (_) => setState(() => _isDragging = true)
                  : null,
              onHorizontalDragUpdate: isMobile
                  ? (details) {
                      setState(() {
                        _dragLongitudeOffset += details.delta.dx * 0.012;
                      });
                    }
                  : null,
              onHorizontalDragEnd: isMobile
                  ? (_) => setState(() => _isDragging = false)
                  : null,
              onHorizontalDragCancel: isMobile
                  ? () => setState(() => _isDragging = false)
                  : null,
              child: Tooltip(
                message:
                    'Dhaka, BD (23.81° N, 90.41° E) · Drag in any direction · Double-click to reset',
                child: RepaintBoundary(
                  child: SizedBox(
                    width: globeSize,
                    height: globeSize,
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, _) {
                        final rotation = _initialLonRad +
                            (_controller.value * 2 * math.pi) +
                            _dragLongitudeOffset;
                        final tilt = _baseTiltRad + _dragPitchOffset;
                        return CustomPaint(
                          isComplex: true,
                          willChange: true,
                          painter: _DottedGlobePainter(
                            rotationRad: rotation,
                            tiltRad: tilt,
                            pulsePhase: _controller.value,
                            sphereBg: colors.background,
                            borderColor: colors.borderStrong,
                            gridColor: colors.border,
                            landColor: colors.textSecondary,
                            oceanDotColor: colors.borderStrong,
                            accentColor: colors.accent,
                            pinColor: colors.statusGreen,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: colors.statusGreen,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '23.8°N · 90.4°E · REMOTE',
                  style: AppTheme.monoStyle(
                    context,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlobePoint {
  const _GlobePoint({
    required this.latRad,
    required this.lonRad,
  });

  final double latRad;
  final double lonRad;
}

class _DottedGlobePainter extends CustomPainter {
  _DottedGlobePainter({
    required this.rotationRad,
    required this.tiltRad,
    required this.pulsePhase,
    required this.sphereBg,
    required this.borderColor,
    required this.gridColor,
    required this.landColor,
    required this.oceanDotColor,
    required this.accentColor,
    required this.pinColor,
  });

  final double rotationRad;
  final double tiltRad;
  final double pulsePhase;
  final Color sphereBg;
  final Color borderColor;
  final Color gridColor;
  final Color landColor;
  final Color oceanDotColor;
  final Color accentColor;
  final Color pinColor;

  static const double _dhakaLatRad = 23.8103 * math.pi / 180;
  static const double _dhakaLonRad = 90.4125 * math.pi / 180;

  static final List<_GlobePoint> _points = _generateLandPoints();

  static List<_GlobePoint> _generateLandPoints() {
    const sampleCount = 5200;
    const goldenRatio = 1.618033988749895;
    final list = <_GlobePoint>[];

    for (var i = 0; i < sampleCount; i++) {
      final y = 1 - (i / (sampleCount - 1)) * 2;
      final lat = math.asin(y.clamp(-1.0, 1.0));
      final lon = ((2 * math.pi * i) / goldenRatio) % (2 * math.pi) - math.pi;

      final latDeg = lat * 180 / math.pi;
      final lonDeg = lon * 180 / math.pi;
      if (_isWorldLand(lonDeg, latDeg)) {
        list.add(_GlobePoint(latRad: lat, lonRad: lon));
      }
    }
    return list;
  }

  // Simplified real-world coastline polygons as (longitude, latitude) pairs.
  static const List<List<(double, double)>> _continents = [
    // North America
    [
      (-165, 65), (-156, 71), (-135, 69), (-110, 68), (-94, 63), (-79, 62),
      (-64, 58), (-55, 52), (-62, 45), (-70, 42), (-75, 35), (-81, 25),
      (-83, 30), (-90, 29), (-97, 26), (-96, 19), (-88, 21), (-84, 10),
      (-78, 8), (-85, 11), (-92, 15), (-105, 20), (-110, 25), (-117, 32),
      (-124, 40), (-125, 49), (-135, 57), (-150, 60), (-162, 55),
    ],
    // Greenland
    [
      (-50, 60), (-42, 65), (-22, 70), (-18, 81), (-42, 83), (-62, 78),
      (-54, 68),
    ],
    // South America
    [
      (-78, 9), (-72, 11), (-62, 10), (-50, 2), (-35, -6), (-38, -14),
      (-41, -22), (-48, -26), (-53, -34), (-62, -39), (-66, -46), (-68, -54),
      (-74, -52), (-73, -40), (-71, -30), (-70, -18), (-77, -12), (-81, -5),
      (-79, 2),
    ],
    // Europe
    [
      (-9, 37), (-9, 43), (-2, 43), (-4, 48), (2, 51), (8, 54), (10, 58),
      (6, 61), (12, 66), (20, 70), (32, 70), (42, 67), (58, 69), (60, 55),
      (48, 46), (40, 44), (30, 46), (28, 41), (23, 37), (19, 40), (14, 45),
      (16, 40), (12, 42), (8, 44), (3, 42), (-5, 36),
    ],
    // UK & Ireland
    [
      (-10, 52), (-6, 55), (-5, 58), (-2, 58), (1, 52), (-5, 50),
    ],
    // Africa
    [
      (-17, 15), (-13, 28), (-6, 36), (10, 37), (12, 33), (25, 32), (33, 31),
      (39, 22), (43, 12), (51, 11), (42, 0), (40, -11), (35, -24), (28, -33),
      (18, -34), (14, -22), (12, -10), (9, -1), (9, 4), (2, 6), (-8, 5),
      (-16, 11),
    ],
    // Madagascar
    [
      (44, -25), (47, -25), (50, -15), (49, -12), (44, -18),
    ],
    // Asia (Arabia, India, Bangladesh, SE Asia, East Asia, Siberia)
    [
      (27, 41), (36, 42), (41, 41), (48, 46), (60, 55), (60, 69), (75, 72),
      (105, 76), (135, 72), (165, 68), (175, 64), (160, 55), (142, 53),
      (135, 44), (129, 35), (126, 39), (122, 39), (118, 39), (122, 31),
      (118, 24), (109, 20), (109, 12), (104, 9), (100, 14), (103, 2),
      (100, 5), (97, 16), (92, 22), (88, 22), (85, 19), (80, 13), (77, 8),
      (73, 19), (68, 23), (62, 25), (56, 26), (50, 29), (58, 22), (53, 16),
      (44, 13), (38, 21), (35, 29), (36, 36), (27, 37),
    ],
    // Japan
    [
      (130, 31), (136, 34), (141, 36), (145, 44), (140, 43), (135, 36),
      (130, 33),
    ],
    // Sumatra & Java
    [
      (95, 5), (100, 1), (106, -6), (114, -8), (114, -7), (105, -5), (98, 2),
    ],
    // Borneo
    [
      (109, -3), (116, -3), (119, 5), (115, 6), (110, 1),
    ],
    // New Guinea
    [
      (132, -2), (141, -3), (150, -10), (145, -8), (136, -5),
    ],
    // Australia
    [
      (114, -22), (122, -17), (130, -12), (136, -12), (142, -11), (146, -18),
      (153, -27), (150, -37), (141, -38), (135, -35), (129, -32), (122, -34),
      (115, -34), (113, -26),
    ],
    // New Zealand
    [
      (167, -46), (173, -42), (178, -37), (174, -35), (172, -41), (168, -45),
    ],
  ];

  static bool _isWorldLand(double lon, double lat) {
    for (final polygon in _continents) {
      if (_pointInPolygon(lon, lat, polygon)) return true;
    }
    return false;
  }

  static bool _pointInPolygon(
    double x,
    double y,
    List<(double, double)> polygon,
  ) {
    var inside = false;
    for (var i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
      final (xi, yi) = polygon[i];
      final (xj, yj) = polygon[j];
      final intersects = ((yi > y) != (yj > y)) &&
          (x < (xj - xi) * (y - yi) / (yj - yi) + xi);
      if (intersects) inside = !inside;
    }
    return inside;
  }

  (double x, double y, double z) _project(double latRad, double lonRad) {
    final rotatedLon = lonRad + rotationRad;
    final cosLat = math.cos(latRad);
    final x0 = cosLat * math.sin(rotatedLon);
    final y0 = -math.sin(latRad);
    final z0 = cosLat * math.cos(rotatedLon);

    // Apply dynamic X-axis pitch (supports full 360° upside-down flipping)
    final cosTilt = math.cos(tiltRad);
    final sinTilt = math.sin(tiltRad);
    final y = y0 * cosTilt - z0 * sinTilt;
    final z = y0 * sinTilt + z0 * cosTilt;
    return (x0, y, z);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 4;
    final sphereRect = Rect.fromCircle(center: center, radius: radius);

    // Subtle outer atmospheric glow
    canvas.drawCircle(
      center,
      radius + 2,
      Paint()
        ..shader = RadialGradient(
          colors: [
            accentColor.withValues(alpha: 0.14),
            Colors.transparent,
          ],
          stops: const [0.78, 1.0],
        ).createShader(
          Rect.fromCircle(center: center, radius: radius + 4),
        ),
    );

    // Sphere background with subtle 3D shading
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.35),
          radius: 1.15,
          colors: [
            accentColor.withValues(alpha: 0.08),
            sphereBg,
          ],
        ).createShader(sphereRect),
    );

    // Faint latitude & longitude graticules (front hemisphere only)
    _drawGraticule(canvas, center, radius);

    // Batch landmass dots into depth buckets using drawPoints (~5 GPU calls
    // instead of ~1,500 individual drawCircle + Paint allocations per frame).
    final backPoints = <Offset>[];
    final nearFar = <Offset>[];
    final nearMid = <Offset>[];
    final nearFront = <Offset>[];

    final scaleR = radius * 0.94;
    for (final pt in _points) {
      final (x, y, z) = _project(pt.latRad, pt.lonRad);
      final pos = Offset(center.dx + x * scaleR, center.dy + y * scaleR);

      if (z < 0) {
        backPoints.add(pos);
      } else if (z < 0.35) {
        nearFar.add(pos);
      } else if (z < 0.72) {
        nearMid.add(pos);
      } else {
        nearFront.add(pos);
      }
    }

    if (backPoints.isNotEmpty) {
      canvas.drawPoints(
        PointMode.points,
        backPoints,
        Paint()
          ..color = oceanDotColor.withValues(alpha: 0.14)
          ..strokeWidth = 1.05
          ..strokeCap = StrokeCap.round,
      );
    }
    if (nearFar.isNotEmpty) {
      canvas.drawPoints(
        PointMode.points,
        nearFar,
        Paint()
          ..color = landColor.withValues(alpha: 0.50)
          ..strokeWidth = 1.35
          ..strokeCap = StrokeCap.round,
      );
    }
    if (nearMid.isNotEmpty) {
      canvas.drawPoints(
        PointMode.points,
        nearMid,
        Paint()
          ..color = Color.lerp(landColor, accentColor, 0.22)!
              .withValues(alpha: 0.78)
          ..strokeWidth = 1.7
          ..strokeCap = StrokeCap.round,
      );
    }
    if (nearFront.isNotEmpty) {
      canvas.drawPoints(
        PointMode.points,
        nearFront,
        Paint()
          ..color = Color.lerp(landColor, accentColor, 0.42)!
              .withValues(alpha: 0.96)
          ..strokeWidth = 2.05
          ..strokeCap = StrokeCap.round,
      );
    }

    // Pulsing location beacon for Dhaka, Bangladesh (23.81°N, 90.41°E)
    final (dx, dy, dz) = _project(_dhakaLatRad, _dhakaLonRad);
    if (dz > -0.05) {
      final px = center.dx + dx * radius * 0.94;
      final py = center.dy + dy * radius * 0.94;
      final visibility = ((dz + 0.05) / 0.35).clamp(0.0, 1.0);
      final pulse = (pulsePhase * 8) % 1.0;

      canvas.drawCircle(
        Offset(px, py),
        3.5 + pulse * 8.5,
        Paint()
          ..color = pinColor.withValues(alpha: (1 - pulse) * 0.45 * visibility)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
      canvas.drawCircle(
        Offset(px, py),
        4.2,
        Paint()..color = pinColor.withValues(alpha: 0.28 * visibility),
      );
      canvas.drawCircle(
        Offset(px, py),
        2.5,
        Paint()..color = pinColor.withValues(alpha: visibility),
      );
    }

    // Crisp outer rim
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  void _drawGraticule(Canvas canvas, Offset center, double radius) {
    final linePaint = Paint()
      ..color = gridColor.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    // Equator + tropics
    for (final latDeg in const [-30.0, 0.0, 30.0]) {
      final latRad = latDeg * math.pi / 180;
      final path = Path();
      var penDown = false;
      for (var deg = -180; deg <= 180; deg += 6) {
        final (x, y, z) = _project(latRad, deg * math.pi / 180);
        if (z >= 0) {
          final sx = center.dx + x * radius * 0.94;
          final sy = center.dy + y * radius * 0.94;
          if (!penDown) {
            path.moveTo(sx, sy);
            penDown = true;
          } else {
            path.lineTo(sx, sy);
          }
        } else {
          penDown = false;
        }
      }
      canvas.drawPath(path, linePaint);
    }

    // 6 meridians
    for (var m = 0; m < 6; m++) {
      final lonRad = (m * 60 - 180) * math.pi / 180;
      final path = Path();
      var penDown = false;
      for (var latDeg = -84; latDeg <= 84; latDeg += 6) {
        final (x, y, z) = _project(latDeg * math.pi / 180, lonRad);
        if (z >= 0) {
          final sx = center.dx + x * radius * 0.94;
          final sy = center.dy + y * radius * 0.94;
          if (!penDown) {
            path.moveTo(sx, sy);
            penDown = true;
          } else {
            path.lineTo(sx, sy);
          }
        } else {
          penDown = false;
        }
      }
      canvas.drawPath(path, linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _DottedGlobePainter oldDelegate) {
    return oldDelegate.rotationRad != rotationRad ||
        oldDelegate.tiltRad != tiltRad ||
        oldDelegate.pulsePhase != pulsePhase ||
        oldDelegate.sphereBg != sphereBg;
  }
}
