abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 16;
  static const double md = 24;
  static const double lg = 40;
  static const double xl = 72;
  static const double xxl = 104;

  static double sectionPadding(double width) {
    if (width >= 1200) return 64;
    if (width >= 750) return 36;
    return 20;
  }

  static double contentMaxWidth(double width) {
    if (width >= 1100) return 1180;
    return width;
  }
}
