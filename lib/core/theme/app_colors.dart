import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.backgroundSubtle,
    required this.surface,
    required this.surfaceElevated,
    required this.border,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.accentSoft,
    required this.accentMuted,
    required this.highlight,
    required this.statusGreen,
    required this.shadow,
    required this.heroGradient,
    required this.glowGradient,
  });

  final Color background;
  final Color backgroundSubtle;
  final Color surface;
  final Color surfaceElevated;
  final Color border;
  final Color borderStrong;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color accentSoft;
  final Color accentMuted;
  final Color highlight;
  final Color statusGreen;
  final Color shadow;
  final LinearGradient heroGradient;
  final LinearGradient glowGradient;

  // Brand reference tones echoing the hero portrait
  static const Color photoBlue = Color(0xFF1B66D6);
  static const Color photoYellow = Color(0xFFF5C400);
  static const Color photoGreen = Color(0xFF0E7C66);

  static const Color primaryAccent = photoBlue;
  static const Color accentSecondary = photoYellow;

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF1B66D6), Color(0xFF4C94FF)],
  );

  static const AppColors dark = AppColors(
    background: Color(0xFF0A0C10),
    backgroundSubtle: Color(0xFF0E1117),
    surface: Color(0xFF12161E),
    surfaceElevated: Color(0xFF181D27),
    border: Color(0xFF222834),
    borderStrong: Color(0xFF343D4F),
    textPrimary: Color(0xFFF4F6F9),
    textSecondary: Color(0xFFA2AAB8),
    textMuted: Color(0xFF6E7787),
    accent: Color(0xFF4C94FF),
    accentSoft: Color(0x1F4C94FF),
    accentMuted: Color(0xFF2E68C4),
    highlight: Color(0xFFFACC15),
    statusGreen: Color(0xFF34D399),
    shadow: Color(0x52000000),
    heroGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF0A0C10),
        Color(0xFF0D1016),
      ],
    ),
    glowGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0x184C94FF),
        Color(0x004C94FF),
      ],
    ),
  );

  static const AppColors light = AppColors(
    background: Color(0xFFF7F7F5),
    backgroundSubtle: Color(0xFFF0F1EE),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF3F4F2),
    border: Color(0xFFE3E5E1),
    borderStrong: Color(0xFFC8CCC4),
    textPrimary: Color(0xFF111318),
    textSecondary: Color(0xFF4B5260),
    textMuted: Color(0xFF767E8C),
    accent: Color(0xFF1B66D6),
    accentSoft: Color(0x141B66D6),
    accentMuted: Color(0xFF3B82C4),
    highlight: Color(0xFFB45309),
    statusGreen: Color(0xFF059669),
    shadow: Color(0x120F172A),
    heroGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFF7F7F5),
        Color(0xFFF2F3F0),
      ],
    ),
    glowGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0x121B66D6),
        Color(0x001B66D6),
      ],
    ),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? backgroundSubtle,
    Color? surface,
    Color? surfaceElevated,
    Color? border,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? accentSoft,
    Color? accentMuted,
    Color? highlight,
    Color? statusGreen,
    Color? shadow,
    LinearGradient? heroGradient,
    LinearGradient? glowGradient,
  }) {
    return AppColors(
      background: background ?? this.background,
      backgroundSubtle: backgroundSubtle ?? this.backgroundSubtle,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      accentMuted: accentMuted ?? this.accentMuted,
      highlight: highlight ?? this.highlight,
      statusGreen: statusGreen ?? this.statusGreen,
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
      backgroundSubtle: Color.lerp(backgroundSubtle, other.backgroundSubtle, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated:
          Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      accentMuted: Color.lerp(accentMuted, other.accentMuted, t)!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
      statusGreen: Color.lerp(statusGreen, other.statusGreen, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      heroGradient: LinearGradient.lerp(heroGradient, other.heroGradient, t)!,
      glowGradient: LinearGradient.lerp(glowGradient, other.glowGradient, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
