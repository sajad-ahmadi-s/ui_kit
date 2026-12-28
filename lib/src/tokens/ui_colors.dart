import 'dart:ui';

abstract final class UiColors {
  /// Shades an accent until white text meets normal-text contrast.
  static Color solidFill(Color accent) {
    const black = Color(0xFF000000);
    if (accent.computeLuminance() <= 0.179) return accent;
    var low = 0.0;
    var high = 1.0;
    for (var index = 0; index < 16; index++) {
      final amount = (low + high) / 2;
      final shade = Color.lerp(accent, black, amount)!;
      if (shade.computeLuminance() > 0.179) {
        low = amount;
      } else {
        high = amount;
      }
    }
    return Color.lerp(accent, black, high)!;
  }

  /// Keeps accent-colored text readable against a theme surface.
  static Color readableAccent(Color accent, Color surface) {
    final background = surface.computeLuminance();
    double contrast(Color color) {
      final foreground = color.computeLuminance();
      return foreground > background
          ? (foreground + .05) / (background + .05)
          : (background + .05) / (foreground + .05);
    }

    final opaque = accent.withValues(alpha: 1);
    if (contrast(opaque) >= 4.5) return opaque;
    final target = background > .179
        ? const Color(0xFF000000)
        : const Color(0xFFFFFFFF);
    var low = 0.0;
    var high = 1.0;
    for (var index = 0; index < 16; index++) {
      final amount = (low + high) / 2;
      if (contrast(Color.lerp(opaque, target, amount)!) < 4.5) {
        low = amount;
      } else {
        high = amount;
      }
    }
    return Color.lerp(opaque, target, high)!;
  }

  /// Returns the higher-contrast ink for an opaque fill.
  static Color onSolid(Color background) =>
      background.computeLuminance() > 0.179
      ? const Color(0xFF000000)
      : const Color(0xFFFFFFFF);

  static const Color cream0 = Color(0xFFF5F5F7);
  static const Color cream1 = Color(0xFFFFFFFF);
  static const Color cream2 = Color(0xFFE7E7EC);
  static const Color creamShadow = Color(0xFFD6D6DC);
  static const Color surfaceMute = Color(0xFFEFEFF2);
  static const Color sage0 = Color(0xFF1D1D1F);
  static const Color sage1 = Color(0xFF3A3A3C);
  static const Color sage2 = Color(0xFFC7C7CC);
  static const Color sage3 = Color(0xFFF0EFFB);
  static const Color ink0 = Color(0xFF1D1D1F);
  static const Color ink1 = Color(0xFF2D2D2F);
  static const Color ink2 = Color(0xFF6E6E73);
  static const Color ink3 = Color(0xFF8A8A8F);
  static const Color ink4 = Color(0xFFB0B0B6);
  static const Color success = Color(0xFF2E7D54);
  static const Color successTint = Color.fromRGBO(47, 138, 91, 0.12);
  static const Color gold = Color(0xFFC0892E);
  static const Color goldTint = Color.fromRGBO(192, 137, 46, 0.14);
  static const Color terracotta = Color(0xFFC75A3F);
  static const Color terracottaTint = Color.fromRGBO(199, 90, 63, 0.14);
  static const Color info = Color(0xFF5B8DEF);
  static const Color infoTint = Color.fromRGBO(91, 141, 239, 0.12);
  static const Color ai1 = Color(0xFFFFB7A8);
  static const Color ai2 = Color(0xFFFFA9C9);
  static const Color ai3 = Color(0xFF9B5CFF);
  static const Color ai4 = Color(0xFF5B8DEF);
  static const Color ai5 = Color(0xFF3FB8A8);
  static const Color aiG1 = Color(0xFFC9B6FF);
  static const Color aiG2 = Color(0xFFAFC8FF);
  static const Color aiTint = Color.fromRGBO(155, 92, 255, 0.12);
  static const double glowStrength = 0.4;
}
