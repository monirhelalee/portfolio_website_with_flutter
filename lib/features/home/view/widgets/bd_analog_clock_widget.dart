import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';

class MoonPhaseInfo {
  const MoonPhaseInfo({
    required this.phase,
    required this.illuminationPercent,
    required this.name,
  });

  /// Normalized lunar cycle fraction in [0.0, 1.0):
  /// 0.0 = New Moon, 0.25 = First Quarter, 0.5 = Full Moon, 0.75 = Last Quarter.
  final double phase;
  final int illuminationPercent;
  final String name;

  static const double _synodicMonthDays = 29.53058867;
  static final DateTime _knownNewMoonUtc = DateTime.utc(2000, 1, 6, 18, 14);

  static MoonPhaseInfo fromUtc(DateTime utcTime) {
    final daysSinceNewMoon =
        utcTime.difference(_knownNewMoonUtc).inSeconds / 86400.0;
    var phase = (daysSinceNewMoon % _synodicMonthDays) / _synodicMonthDays;
    if (phase < 0) phase += 1.0;

    final illumination = ((1 - math.cos(2 * math.pi * phase)) / 2 * 100).round();

    final String name;
    if (phase < 0.03 || phase >= 0.97) {
      name = 'New Moon';
    } else if (phase < 0.22) {
      name = 'Waxing Crescent';
    } else if (phase < 0.28) {
      name = 'First Quarter';
    } else if (phase < 0.47) {
      name = 'Waxing Gibbous';
    } else if (phase < 0.53) {
      name = 'Full Moon';
    } else if (phase < 0.72) {
      name = 'Waning Gibbous';
    } else if (phase < 0.78) {
      name = 'Last Quarter';
    } else {
      name = 'Waning Crescent';
    }

    return MoonPhaseInfo(
      phase: phase,
      illuminationPercent: illumination,
      name: name,
    );
  }
}

class BdAnalogClockCard extends StatefulWidget {
  const BdAnalogClockCard({super.key});

  @override
  State<BdAnalogClockCard> createState() => _BdAnalogClockCardState();
}

class _BdAnalogClockCardState extends State<BdAnalogClockCard> {
  late DateTime _utcTime;
  Timer? _timer;

  DateTime get _bdTime => _utcTime.add(const Duration(hours: 6));

  @override
  void initState() {
    super.initState();
    _utcTime = DateTime.now().toUtc();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _utcTime = DateTime.now().toUtc();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formattedTime {
    final bd = _bdTime;
    final hour12 = bd.hour % 12 == 0 ? 12 : bd.hour % 12;
    final minute = bd.minute.toString().padLeft(2, '0');
    final second = bd.second.toString().padLeft(2, '0');
    final period = bd.hour >= 12 ? 'PM' : 'AM';
    return '$hour12:$minute:$second $period';
  }

  static const _weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
  static const _months = [
    'JAN',
    'FEB',
    'MAR',
    'APR',
    'MAY',
    'JUN',
    'JUL',
    'AUG',
    'SEP',
    'OCT',
    'NOV',
    'DEC',
  ];

  String get _formattedDate {
    final bd = _bdTime;
    final weekday = _weekdays[bd.weekday - 1];
    final month = _months[bd.month - 1];
    return '$weekday, ${bd.day} $month ${bd.year}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final moon = MoonPhaseInfo.fromUtc(_utcTime);
    final isMobile = Responsive.isMobile(context);
    final dialSize = isMobile ? 196.0 : 196.0;

    return GlassCardWidget(
      padding: const EdgeInsets.all(14),
      child: Center(
        child: Tooltip(
          message:
              'Dhaka, BD · $_formattedTime · $_formattedDate · ${moon.name} (${moon.illuminationPercent}% lit)',
          child: RepaintBoundary(
            child: SizedBox(
              width: dialSize,
              height: dialSize,
              child: CustomPaint(
                isComplex: true,
                willChange: true,
                painter: _AnalogClockPainter(
                time: _bdTime,
                formattedTime: _formattedTime,
                moonPhase: moon.phase,
                faceColor: colors.background,
                dateWindowBgColor: colors.surfaceElevated,
                borderColor: colors.borderStrong,
                tickColor: colors.borderStrong,
                majorTickColor: colors.textSecondary,
                hourHandColor: colors.textPrimary,
                minuteHandColor: colors.textPrimary,
                secondHandColor: colors.accent,
                centerCapColor: colors.surface,
              ),
            ),
          ),
          ),
        ),
      ),
    );
  }
}

class _AnalogClockPainter extends CustomPainter {
  const _AnalogClockPainter({
    required this.time,
    required this.formattedTime,
    required this.moonPhase,
    required this.faceColor,
    required this.dateWindowBgColor,
    required this.borderColor,
    required this.tickColor,
    required this.majorTickColor,
    required this.hourHandColor,
    required this.minuteHandColor,
    required this.secondHandColor,
    required this.centerCapColor,
  });

  final DateTime time;
  final String formattedTime;
  final double moonPhase;
  final Color faceColor;
  final Color dateWindowBgColor;
  final Color borderColor;
  final Color tickColor;
  final Color majorTickColor;
  final Color hourHandColor;
  final Color minuteHandColor;
  final Color secondHandColor;
  final Color centerCapColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 2;

    // Dial face
    canvas.drawCircle(center, radius, Paint()..color = faceColor);

    // Outer hairline bezel
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    // 60 minute / 12 hour ticks
    for (var i = 0; i < 60; i++) {
      final isQuarter = i % 15 == 0;
      final isHour = i % 5 == 0;
      final angle = (i * 6 - 90) * math.pi / 180;

      final outer = radius - 4.5;
      final isThreeOClock = i == 15;
      final inner = isThreeOClock
          ? radius - 8.5
          : isQuarter
              ? radius - 14
              : isHour
                  ? radius - 10.5
                  : radius - 7;

      final paint = Paint()
        ..color = isQuarter
            ? majorTickColor
            : isHour
                ? majorTickColor.withValues(alpha: 0.75)
                : tickColor.withValues(alpha: 0.55)
        ..strokeWidth = isQuarter
            ? 2.1
            : isHour
                ? 1.35
                : 0.85
        ..strokeCap = StrokeCap.round;

      final p1 = Offset(
        center.dx + inner * math.cos(angle),
        center.dy + inner * math.sin(angle),
      );
      final p2 = Offset(
        center.dx + outer * math.cos(angle),
        center.dy + outer * math.sin(angle),
      );
      canvas.drawLine(p1, p2, paint);
    }

    // Horological dial signature & complications (beneath hands)
    _drawDialSignature(canvas, center, radius);
    _drawDigitalTimeComplication(canvas, center, radius);
    _drawDateWindowComplication(canvas, center, radius);
    _drawMoonPhaseComplication(canvas, center, radius);

    // Hour hand
    final hourAngle =
        (((time.hour % 12) + time.minute / 60.0) * 30 - 90) * math.pi / 180;
    _drawHand(
      canvas: canvas,
      center: center,
      angle: hourAngle,
      length: radius * 0.48,
      tail: radius * 0.12,
      color: hourHandColor,
      strokeWidth: 3.1,
    );

    // Minute hand
    final minuteAngle =
        ((time.minute + time.second / 60.0) * 6 - 90) * math.pi / 180;
    _drawHand(
      canvas: canvas,
      center: center,
      angle: minuteAngle,
      length: radius * 0.70,
      tail: radius * 0.14,
      color: minuteHandColor,
      strokeWidth: 2.1,
    );

    // Second hand
    final secondAngle = (time.second * 6 - 90) * math.pi / 180;
    _drawHand(
      canvas: canvas,
      center: center,
      angle: secondAngle,
      length: radius * 0.78,
      tail: radius * 0.20,
      color: secondHandColor,
      strokeWidth: 1.25,
    );

    // Center hub
    canvas.drawCircle(center, 4.0, Paint()..color = secondHandColor);
    canvas.drawCircle(center, 1.6, Paint()..color = centerCapColor);
  }

  void _drawDialSignature(
    Canvas canvas,
    Offset dialCenter,
    double dialRadius,
  ) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: 'DHAKA, BD',
        style: TextStyle(
          color: majorTickColor.withValues(alpha: 0.85),
          fontSize: dialRadius * 0.095,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    textPainter.paint(
      canvas,
      Offset(
        dialCenter.dx - textPainter.width / 2,
        dialCenter.dy - dialRadius * 0.57 - textPainter.height / 2,
      ),
    );
  }

  void _drawDigitalTimeComplication(
    Canvas canvas,
    Offset dialCenter,
    double dialRadius,
  ) {
    final lcdCenter = Offset(dialCenter.dx, dialCenter.dy - dialRadius * 0.31);
    final lcdWidth = dialRadius * 0.86;
    final lcdHeight = dialRadius * 0.21;
    final rect = Rect.fromCenter(
      center: lcdCenter,
      width: lcdWidth,
      height: lcdHeight,
    );
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(4));

    canvas.drawRRect(rrect, Paint()..color = dateWindowBgColor);
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9,
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text: formattedTime,
        style: TextStyle(
          color: hourHandColor,
          fontSize: dialRadius * 0.108,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    textPainter.paint(
      canvas,
      Offset(
        lcdCenter.dx - textPainter.width / 2,
        lcdCenter.dy - textPainter.height / 2,
      ),
    );
  }

  static const _weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

  void _drawDateWindowComplication(
    Canvas canvas,
    Offset dialCenter,
    double dialRadius,
  ) {
    final windowCenter = Offset(dialCenter.dx + dialRadius * 0.46, dialCenter.dy);
    final windowWidth = dialRadius * 0.54;
    final windowHeight = dialRadius * 0.21;
    final rect = Rect.fromCenter(
      center: windowCenter,
      width: windowWidth,
      height: windowHeight,
    );
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(3));

    canvas.drawRRect(rrect, Paint()..color = dateWindowBgColor);
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9,
    );

    final dayName = _weekdays[time.weekday - 1];
    final dayNumber = time.day.toString().padLeft(2, '0');
    final fontSize = dialRadius * 0.125;

    final textPainter = TextPainter(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$dayName ',
            style: TextStyle(
              color: majorTickColor,
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
          TextSpan(
            text: dayNumber,
            style: TextStyle(
              color: hourHandColor,
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    textPainter.paint(
      canvas,
      Offset(
        windowCenter.dx - textPainter.width / 2,
        windowCenter.dy - textPainter.height / 2,
      ),
    );
  }

  void _drawMoonPhaseComplication(
    Canvas canvas,
    Offset dialCenter,
    double dialRadius,
  ) {
    final subCenter = Offset(dialCenter.dx, dialCenter.dy + dialRadius * 0.41);
    final subRadius = dialRadius * 0.27;
    final subRect = Rect.fromCircle(center: subCenter, radius: subRadius);

    canvas.save();
    canvas.clipPath(Path()..addOval(subRect));

    // Midnight sky dial disc
    final skyPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(0, -0.3),
        radius: 1.1,
        colors: [
          Color(0xFF16284C),
          Color(0xFF0A1326),
        ],
      ).createShader(subRect);
    canvas.drawCircle(subCenter, subRadius, skyPaint);

    // Delicate golden micro-stars
    final starPaint = Paint()..color = const Color(0xCCF7E6A8);
    final stars = [
      Offset(subCenter.dx - subRadius * 0.56, subCenter.dy - subRadius * 0.40),
      Offset(subCenter.dx + subRadius * 0.58, subCenter.dy - subRadius * 0.32),
      Offset(subCenter.dx - subRadius * 0.48, subCenter.dy + subRadius * 0.46),
      Offset(subCenter.dx + subRadius * 0.46, subCenter.dy + subRadius * 0.44),
    ];
    for (final star in stars) {
      canvas.drawCircle(star, 0.75, starPaint);
    }

    // Moon disc geometry inside the night sky aperture
    final moonRadius = subRadius * 0.54;
    final moonRect = Rect.fromCircle(center: subCenter, radius: moonRadius);

    // Subtle dark-side lunar shadow disc
    canvas.drawCircle(
      subCenter,
      moonRadius,
      Paint()..color = const Color(0xFF1C2D4D),
    );

    // Accurate illuminated lunar phase terminator
    final litPath = _buildLitMoonPath(subCenter, moonRadius, moonPhase);
    final litPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.25, -0.25),
        radius: 1.0,
        colors: [
          Color(0xFFFFF4C2),
          Color(0xFFF3CF6B),
        ],
      ).createShader(moonRect);
    canvas.drawPath(litPath, litPaint);

    // Subtle lunar rim highlight
    canvas.drawCircle(
      subCenter,
      moonRadius,
      Paint()
        ..color = const Color(0x33FFF4C2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.6,
    );

    canvas.restore();

    // Recessed sub-dial bezel ring
    canvas.drawCircle(
      subCenter,
      subRadius,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );
  }

  /// Builds the exact illuminated region of a sphere at normalized lunar phase
  /// `p` in [0, 1): waxing illuminates the right limb, waning the left limb.
  Path _buildLitMoonPath(Offset center, double r, double p) {
    final path = Path();
    if (p <= 0.005 || p >= 0.995) {
      return path; // New moon
    }
    if ((p - 0.5).abs() <= 0.005) {
      return path..addOval(Rect.fromCircle(center: center, radius: r));
    }

    final waxing = p < 0.5;
    final k = math.cos(2 * math.pi * p); // +1 at new, 0 at quarter, -1 at full
    const steps = 40;

    // Outer limb semicircle (right for waxing, left for waning)
    for (var i = 0; i <= steps; i++) {
      final t = -math.pi / 2 + (math.pi * i / steps);
      final x = center.dx + (waxing ? r * math.cos(t) : -r * math.cos(t));
      final y = center.dy + r * math.sin(t);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    // Inner terminator ellipse returning from bottom to top
    for (var i = steps; i >= 0; i--) {
      final t = -math.pi / 2 + (math.pi * i / steps);
      final termX = r * k * math.cos(t);
      final x = center.dx + (waxing ? termX : -termX);
      final y = center.dy + r * math.sin(t);
      path.lineTo(x, y);
    }

    path.close();
    return path;
  }

  void _drawHand({
    required Canvas canvas,
    required Offset center,
    required double angle,
    required double length,
    required double tail,
    required Color color,
    required double strokeWidth,
  }) {
    final start = Offset(
      center.dx - tail * math.cos(angle),
      center.dy - tail * math.sin(angle),
    );
    final end = Offset(
      center.dx + length * math.cos(angle),
      center.dy + length * math.sin(angle),
    );
    canvas.drawLine(
      start,
      end,
      Paint()
        ..color = color
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _AnalogClockPainter oldDelegate) {
    return oldDelegate.time.second != time.second ||
        oldDelegate.time.minute != time.minute ||
        oldDelegate.time.hour != time.hour ||
        oldDelegate.time.day != time.day ||
        oldDelegate.moonPhase != moonPhase ||
        oldDelegate.faceColor != faceColor ||
        oldDelegate.dateWindowBgColor != dateWindowBgColor ||
        oldDelegate.secondHandColor != secondHandColor;
  }
}
