import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accentMuted,
    required this.highlight,
    required this.shadow,
    required this.heroGradient,
    required this.glowGradient,
  });

  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accentMuted;
  final Color highlight;
  final Color shadow;
  final LinearGradient heroGradient;
  final LinearGradient glowGradient;

  // Brand accents shared across themes (from hero portrait)
  static const Color photoBlue = Color(0xFF1B75BC);
  static const Color photoYellow = Color(0xFFFFDC00);
  static const Color photoGreen = Color(0xFF004B49);

  static const Color accent = photoBlue;
  static const Color accentSecondary = photoYellow;

  static const LinearGradient accentGradient = LinearGradient(
    colors: [photoBlue, photoYellow],
  );

  static const AppColors dark = AppColors(
    background: Color(0xFF0A1628),
    surface: Color(0xFF0F1F38),
    surfaceElevated: Color(0xFF152A4A),
    border: Color(0xFF243B5C),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFF94A3B8),
    textMuted: Color(0xFF64748B),
    accentMuted: Color(0xFF2D6BB5),
    highlight: photoYellow,
    shadow: Color(0x40000000),
    heroGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF0A1628),
        Color(0xFF0F2240),
        Color(0xFF0A1628),
      ],
    ),
    glowGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0x331B75BC),
        Color(0x1AFFDC00),
        Colors.transparent,
      ],
    ),
  );

  static const AppColors light = AppColors(
    background: Color(0xFFF0F4F9),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF7FAFD),
    border: Color(0xFFD5DEEA),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    textMuted: Color(0xFF64748B),
    accentMuted: Color(0xFF3B82C4),
    highlight: Color(0xFFB45309),
    shadow: Color(0x1A0F172A),
    heroGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFFF0F4F9),
        Color(0xFFE4EEF8),
        Color(0xFFF0F4F9),
      ],
    ),
    glowGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0x221B75BC),
        Color(0x14FFDC00),
        Colors.transparent,
      ],
    ),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accentMuted,
    Color? highlight,
    Color? shadow,
    LinearGradient? heroGradient,
    LinearGradient? glowGradient,
  }) {
    return AppColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accentMuted: accentMuted ?? this.accentMuted,
      highlight: highlight ?? this.highlight,
      shadow: shadow ?? this.shadow,
      heroGradient: heroGradient ?? this.heroGradient,
      glowGradient: glowGradient ?? this.glowGradient,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated:
          Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accentMuted: Color.lerp(accentMuted, other.accentMuted, t)!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      heroGradient: LinearGradient.lerp(heroGradient, other.heroGradient, t)!,
      glowGradient: LinearGradient.lerp(glowGradient, other.glowGradient, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
