import 'package:flutter/animation.dart' show Cubic;
import 'package:flutter/painting.dart' show BoxShadow, Color, HSLColor;

import 'package:ui_kit/src/tokens/ui_colors.dart';
import 'package:ui_kit/src/tokens/ui_elevation.dart';
import 'package:ui_kit/src/tokens/ui_layout.dart';
import 'package:ui_kit/src/tokens/ui_motion.dart';
import 'package:ui_kit/src/tokens/ui_radius.dart';
import 'package:ui_kit/src/tokens/ui_spacing.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';

final class UiThemeData {
  const UiThemeData.paper()
    : colors = const UiThemeColors.paper(),
      typography = const UiThemeTypography.paper(),
      spacing = const UiThemeSpacing.paper(),
      radius = const UiThemeRadius.paper(),
      elevation = const UiThemeElevation.paper(),
      motion = const UiThemeMotion.paper(),
      layout = const UiThemeLayout.paper();

  const UiThemeData.sand() : this._(const UiThemeColors.sand());

  const UiThemeData.mist() : this._(const UiThemeColors.mist());

  const UiThemeData.sage() : this._(const UiThemeColors.sage());

  const UiThemeData.lavender() : this._(const UiThemeColors.lavender());

  const UiThemeData.rose() : this._(const UiThemeColors.rose());

  const UiThemeData.porcelain() : this._(const UiThemeColors.porcelain());

  const UiThemeData.midnight() : this._(const UiThemeColors.midnight());

  const UiThemeData.charcoal() : this._(const UiThemeColors.charcoal());

  const UiThemeData.obsidian() : this._(const UiThemeColors.obsidian());

  factory UiThemeData.darkFrom({required Color accentColor}) =>
      UiThemeData._(UiThemeColors.darkFrom(accentColor: accentColor));

  const UiThemeData._(this.colors)
    : typography = const UiThemeTypography.paper(),
      spacing = const UiThemeSpacing.paper(),
      radius = const UiThemeRadius.paper(),
      elevation = const UiThemeElevation.paper(),
      motion = const UiThemeMotion.paper(),
      layout = const UiThemeLayout.paper();

  const UiThemeData({
    this.colors = const UiThemeColors.paper(),
    this.typography = const UiThemeTypography.paper(),
    this.motion = const UiThemeMotion.paper(),
    this.radius = const UiThemeRadius.paper(),
    this.spacing = const UiThemeSpacing.paper(),
    this.elevation = const UiThemeElevation.paper(),
    this.layout = const UiThemeLayout.paper(),
  });

  UiThemeData withAccent(Color accent) => UiThemeData(
    colors: colors.withAccent(accent),
    typography: typography,
    motion: motion,
    spacing: spacing,
    radius: radius,
    elevation: elevation,
    layout: layout,
  );

  final UiThemeColors colors;
  final UiThemeTypography typography;
  final UiThemeSpacing spacing;
  final UiThemeRadius radius;
  final UiThemeElevation elevation;
  final UiThemeMotion motion;
  final UiThemeLayout layout;
}

final class UiThemeColors {
  /// The selected theme accent used by interactive controls.
  Color get primary => ai4;

  /// A shaded accent for filled controls.
  Color get primaryFill => UiColors.solidFill(primary);
  Color get onPrimary => UiColors.onSolid(primaryFill);

  const UiThemeColors.paper()
    : cream0 = UiColors.cream0,
      cream1 = UiColors.cream1,
      cream2 = UiColors.cream2,
      creamShadow = UiColors.creamShadow,
      surfaceMute = UiColors.surfaceMute,
      sage0 = UiColors.sage0,
      sage1 = UiColors.sage1,
      sage2 = UiColors.sage2,
      sage3 = UiColors.sage3,
      ink0 = UiColors.ink0,
      ink1 = UiColors.ink1,
      ink2 = UiColors.ink2,
      ink3 = UiColors.ink3,
      ink4 = UiColors.ink4,
      success = UiColors.success,
      successTint = UiColors.successTint,
      gold = UiColors.gold,
      goldTint = UiColors.goldTint,
      terracotta = UiColors.terracotta,
      terracottaTint = UiColors.terracottaTint,
      info = UiColors.info,
      infoTint = UiColors.infoTint,
      ai1 = UiColors.ai1,
      ai2 = UiColors.ai2,
      ai3 = UiColors.ai3,
      ai4 = UiColors.ai4,
      ai5 = UiColors.ai5,
      aiG1 = UiColors.aiG1,
      aiG2 = UiColors.aiG2,
      aiTint = UiColors.aiTint,
      glowStrength = UiColors.glowStrength;

  const UiThemeColors.sand()
    : this.custom(
        cream0: const Color(0xFFF6F1E8),
        cream1: const Color(0xFFFFFDF7),
        cream2: const Color(0xFFE7DECE),
        creamShadow: const Color(0xFFD8CDB8),
        surfaceMute: const Color(0xFFF0E9DB),
        sage3: const Color.fromRGBO(192, 132, 58, 0.1),
        ink0: const Color(0xFF241F16),
        ink1: const Color(0xFF3A3327),
        ink2: const Color(0xFF73695A),
        ink3: const Color(0xFF9A907D),
        ink4: const Color(0xFFC2B8A4),
        success: const Color(0xFF3E7D4E),
        successTint: const Color.fromRGBO(62, 125, 78, 0.12),
        gold: const Color(0xFFB57E2E),
        goldTint: const Color.fromRGBO(181, 126, 46, 0.16),
        terracotta: const Color(0xFFBE5436),
        terracottaTint: const Color.fromRGBO(190, 84, 54, 0.12),
        info: const Color(0xFF5B8DEF),
        infoTint: const Color.fromRGBO(91, 141, 239, 0.12),
        ai3: const Color(0xFFC0843A),
        ai4: const Color(0xFFD99441),
        ai5: const Color(0xFFE0B45C),
        aiTint: const Color.fromRGBO(192, 132, 58, 0.12),
      );

  const UiThemeColors.mist()
    : this.custom(
        cream0: const Color(0xFFEEF2F7),
        cream1: const Color(0xFFFFFFFF),
        cream2: const Color(0xFFE0E6EF),
        creamShadow: const Color(0xFFCDD6E2),
        surfaceMute: const Color(0xFFE8EDF4),
        sage3: const Color.fromRGBO(63, 111, 214, 0.1),
        ink0: const Color(0xFF141A24),
        ink1: const Color(0xFF2A3340),
        ink2: const Color(0xFF5C6675),
        ink3: const Color(0xFF8A93A2),
        ink4: const Color(0xFFB4BCC8),
        success: const Color(0xFF2E7D6B),
        successTint: const Color.fromRGBO(46, 125, 107, 0.12),
        gold: const Color(0xFFB5803D),
        goldTint: const Color.fromRGBO(181, 128, 61, 0.16),
        terracotta: const Color(0xFFC75A3F),
        terracottaTint: const Color.fromRGBO(199, 90, 63, 0.12),
        info: const Color(0xFF3F6FD6),
        infoTint: const Color.fromRGBO(63, 111, 214, 0.12),
        ai3: const Color(0xFF3F6FD6),
        ai4: const Color(0xFF4F8FE0),
        ai5: const Color(0xFF4FB6D8),
        aiTint: const Color.fromRGBO(63, 111, 214, 0.12),
      );

  const UiThemeColors.sage()
    : this.custom(
        cream0: const Color(0xFFEDF2EE),
        cream1: const Color(0xFFFFFFFF),
        cream2: const Color(0xFFDCE6DE),
        creamShadow: const Color(0xFFC8D6CC),
        surfaceMute: const Color(0xFFE6EDE8),
        sage3: const Color.fromRGBO(63, 167, 123, 0.1),
        ink0: const Color(0xFF16201A),
        ink1: const Color(0xFF2C362E),
        ink2: const Color(0xFF5F6B62),
        ink3: const Color(0xFF8A958C),
        ink4: const Color(0xFFB4BEB6),
        success: const Color(0xFF2E7D54),
        successTint: const Color.fromRGBO(46, 125, 84, 0.12),
        gold: const Color(0xFFB5803D),
        goldTint: const Color.fromRGBO(181, 128, 61, 0.16),
        terracotta: const Color(0xFFC75A3F),
        terracottaTint: const Color.fromRGBO(199, 90, 63, 0.12),
        info: const Color(0xFF4F8FE0),
        infoTint: const Color.fromRGBO(79, 143, 224, 0.12),
        ai3: const Color(0xFF3FA77B),
        ai4: const Color(0xFF4FB88A),
        ai5: const Color(0xFF5BBFA0),
        aiTint: const Color.fromRGBO(63, 167, 123, 0.12),
      );

  const UiThemeColors.lavender()
    : this.custom(
        cream0: const Color(0xFFEFEBF7),
        cream1: const Color(0xFFFFFFFF),
        cream2: const Color(0xFFE2DBF0),
        creamShadow: const Color(0xFFD2C9E8),
        surfaceMute: const Color(0xFFE9E3F3),
        sage3: const Color.fromRGBO(122, 79, 214, 0.1),
        ink0: const Color(0xFF1C1726),
        ink1: const Color(0xFF2E2740),
        ink2: const Color(0xFF655C75),
        ink3: const Color(0xFF8E85A2),
        ink4: const Color(0xFFB8B0C8),
        success: const Color(0xFF2E7D54),
        successTint: const Color.fromRGBO(46, 125, 84, 0.12),
        gold: const Color(0xFFB5803D),
        goldTint: const Color.fromRGBO(181, 128, 61, 0.16),
        terracotta: const Color(0xFFC75A3F),
        terracottaTint: const Color.fromRGBO(199, 90, 63, 0.12),
        info: const Color(0xFF6E5CFF),
        infoTint: const Color.fromRGBO(110, 92, 255, 0.12),
        ai3: const Color(0xFF7A4FD6),
        ai4: const Color(0xFF9B5CFF),
        ai5: const Color(0xFFB36CE8),
        aiTint: const Color.fromRGBO(122, 79, 214, 0.12),
      );

  const UiThemeColors.rose()
    : this.custom(
        cream0: const Color(0xFFF8EEF1),
        cream1: const Color(0xFFFFFFFF),
        cream2: const Color(0xFFEEDCE3),
        creamShadow: const Color(0xFFE4C9D3),
        surfaceMute: const Color(0xFFF3E5EB),
        sage3: const Color.fromRGBO(224, 85, 127, 0.1),
        ink0: const Color(0xFF241720),
        ink1: const Color(0xFF3A2730),
        ink2: const Color(0xFF755C68),
        ink3: const Color(0xFFA2858F),
        ink4: const Color(0xFFC8B0BC),
        success: const Color(0xFF2E7D54),
        successTint: const Color.fromRGBO(46, 125, 84, 0.12),
        gold: const Color(0xFFB5803D),
        goldTint: const Color.fromRGBO(181, 128, 61, 0.16),
        terracotta: const Color(0xFFC0392E),
        terracottaTint: const Color.fromRGBO(192, 57, 46, 0.12),
        info: const Color(0xFF5B8DEF),
        infoTint: const Color.fromRGBO(91, 141, 239, 0.12),
        ai3: const Color(0xFFE0557F),
        ai4: const Color(0xFFF47FA8),
        ai5: const Color(0xFFFF9EC2),
        aiTint: const Color.fromRGBO(224, 85, 127, 0.12),
      );

  const UiThemeColors.porcelain()
    : this.custom(
        cream0: const Color(0xFFF1F3F5),
        cream1: const Color(0xFFFFFFFF),
        cream2: const Color(0xFFE5E7EA),
        creamShadow: const Color(0xFFD4D7DC),
        surfaceMute: const Color(0xFFEAEDF0),
        sage3: const Color.fromRGBO(91, 127, 176, 0.1),
        ink0: const Color(0xFF181A1D),
        ink1: const Color(0xFF2C3035),
        ink2: const Color(0xFF646A72),
        ink3: const Color(0xFF8C939C),
        ink4: const Color(0xFFB6BCC4),
        success: const Color(0xFF2E7D6B),
        successTint: const Color.fromRGBO(46, 125, 107, 0.12),
        gold: const Color(0xFFB5803D),
        goldTint: const Color.fromRGBO(181, 128, 61, 0.16),
        terracotta: const Color(0xFFC75A3F),
        terracottaTint: const Color.fromRGBO(199, 90, 63, 0.12),
        info: const Color(0xFF5B7FB0),
        infoTint: const Color.fromRGBO(91, 127, 176, 0.12),
        ai3: const Color(0xFF5B7FB0),
        ai4: const Color(0xFF6E93C9),
        ai5: const Color(0xFF5FB0B8),
        aiTint: const Color.fromRGBO(91, 127, 176, 0.12),
      );

  const UiThemeColors.midnight()
    : this.custom(
        cream0: const Color(0xFF0E1117),
        cream1: const Color(0xFF171C24),
        cream2: const Color.fromRGBO(255, 255, 255, 0.09),
        creamShadow: const Color.fromRGBO(0, 0, 0, 0.5),
        surfaceMute: const Color(0xFF1F2530),
        sage0: const Color(0xFF9B7CFF),
        sage3: const Color.fromRGBO(155, 124, 255, 0.18),
        ink0: const Color(0xFFF4F6FA),
        ink1: const Color(0xFFDCE0E8),
        ink2: const Color(0xFFAEB6C4),
        ink3: const Color(0xFF8B93A3),
        ink4: const Color(0xFF697184),
        success: const Color(0xFF4FC08C),
        successTint: const Color.fromRGBO(79, 192, 140, 0.2),
        gold: const Color(0xFFE0B24B),
        goldTint: const Color.fromRGBO(224, 178, 75, 0.22),
        terracotta: const Color(0xFFF0795F),
        terracottaTint: const Color.fromRGBO(240, 121, 95, 0.2),
        info: const Color(0xFF6E9BFF),
        infoTint: const Color.fromRGBO(110, 155, 255, 0.2),
        ai3: const Color(0xFF9B7CFF),
        ai4: const Color(0xFF6E9BFF),
        ai5: const Color(0xFF4FD0C0),
        aiTint: const Color.fromRGBO(155, 124, 255, 0.2),
      );

  const UiThemeColors.charcoal()
    : this.custom(
        cream0: const Color(0xFF141414),
        cream1: const Color(0xFF1E1E20),
        cream2: const Color.fromRGBO(255, 255, 255, 0.08),
        creamShadow: const Color.fromRGBO(0, 0, 0, 0.55),
        surfaceMute: const Color(0xFF26262A),
        sage0: const Color(0xFFE0A94B),
        sage3: const Color.fromRGBO(224, 169, 75, 0.18),
        ink0: const Color(0xFFF6F4F0),
        ink1: const Color(0xFFE0DDD6),
        ink2: const Color(0xFFB2ADA3),
        ink3: const Color(0xFF908B80),
        ink4: const Color(0xFF6C675C),
        success: const Color(0xFF4FB585),
        successTint: const Color.fromRGBO(79, 181, 133, 0.2),
        gold: const Color(0xFFE6B84F),
        goldTint: const Color.fromRGBO(230, 184, 79, 0.22),
        terracotta: const Color(0xFFE8795F),
        terracottaTint: const Color.fromRGBO(232, 121, 95, 0.2),
        info: const Color(0xFF6E9BD9),
        infoTint: const Color.fromRGBO(110, 155, 217, 0.2),
        ai3: const Color(0xFFE0A94B),
        ai4: const Color(0xFFD9784A),
        ai5: const Color(0xFFD9B65C),
        aiTint: const Color.fromRGBO(224, 169, 75, 0.2),
      );

  const UiThemeColors.obsidian()
    : this.custom(
        cream0: const Color(0xFF0A0A0E),
        cream1: const Color(0xFF15151C),
        cream2: const Color.fromRGBO(255, 255, 255, 0.1),
        creamShadow: const Color.fromRGBO(0, 0, 0, 0.6),
        surfaceMute: const Color(0xFF1D1D26),
        sage0: const Color(0xFFB06CFF),
        sage3: const Color.fromRGBO(176, 108, 255, 0.18),
        ink0: const Color(0xFFF4F4FA),
        ink1: const Color(0xFFD8D8E4),
        ink2: const Color(0xFFA9A9BA),
        ink3: const Color(0xFF86869A),
        ink4: const Color(0xFF646476),
        success: const Color(0xFF45C892),
        successTint: const Color.fromRGBO(69, 200, 146, 0.2),
        gold: const Color(0xFFE6B84F),
        goldTint: const Color.fromRGBO(230, 184, 79, 0.22),
        terracotta: const Color(0xFFFF7E63),
        terracottaTint: const Color.fromRGBO(255, 126, 99, 0.2),
        info: const Color(0xFF5B8DEF),
        infoTint: const Color.fromRGBO(91, 141, 239, 0.2),
        ai3: const Color(0xFFB06CFF),
        ai4: const Color(0xFF5B8DEF),
        ai5: const Color(0xFF3FD0B8),
        aiTint: const Color.fromRGBO(176, 108, 255, 0.2),
      );

  /// Overrides accent tokens while retaining surfaces, inks and semantic colors.
  UiThemeColors withAccent(Color accent) {
    final dark = cream0.computeLuminance() < .179;
    final surface = dark
        ? (cream0.computeLuminance() > cream1.computeLuminance()
              ? cream0
              : cream1)
        : (cream0.computeLuminance() < cream1.computeLuminance()
              ? cream0
              : cream1);
    final primary = UiColors.readableAccent(accent, surface);
    final blend = dark ? const Color(0xFF000000) : const Color(0xFFFFFFFF);
    return UiThemeColors.custom(
      cream0: cream0,
      cream1: cream1,
      cream2: cream2,
      creamShadow: creamShadow,
      surfaceMute: surfaceMute,
      ink0: ink0,
      ink1: ink1,
      ink2: ink2,
      ink3: ink3,
      ink4: ink4,
      success: success,
      successTint: successTint,
      gold: gold,
      goldTint: goldTint,
      terracotta: terracotta,
      terracottaTint: terracottaTint,
      info: info,
      infoTint: infoTint,
      sage0: sage0,
      sage1: sage1,
      sage2: sage2,
      glowStrength: glowStrength,
      sage3: primary.withValues(alpha: dark ? .18 : .1),
      ai1: Color.lerp(primary, blend, .6)!,
      ai2: Color.lerp(primary, blend, .4)!,
      ai3: primary,
      ai4: primary,
      ai5: Color.lerp(primary, dark ? const Color(0xFFFFFFFF) : blend, .2)!,
      aiG1: Color.lerp(primary, blend, .7)!,
      aiG2: Color.lerp(primary, blend, .5)!,
      aiTint: primary.withValues(alpha: dark ? .2 : .12),
    );
  }

  factory UiThemeColors.darkFrom({required Color accentColor}) {
    final accent = _tone(accentColor, lightness: 0.68, saturation: 0.72);
    final accentStrong = _tone(accentColor, lightness: 0.78, saturation: 0.76);
    final accentMuted = _tone(accentColor, lightness: 0.55, saturation: 0.62);
    final background = Color.lerp(const Color(0xFF0D1016), accentColor, 0.06)!;
    final surface = Color.lerp(const Color(0xFF171B24), accentColor, 0.1)!;

    return UiThemeColors.custom(
      cream0: background,
      cream1: surface,
      cream2: const Color.fromRGBO(255, 255, 255, 0.11),
      creamShadow: const Color.fromRGBO(0, 0, 0, 0.55),
      surfaceMute: Color.lerp(surface, const Color(0xFFFFFFFF), 0.08)!,
      sage0: accent,
      sage1: accentMuted,
      sage2: const Color.fromRGBO(255, 255, 255, 0.42),
      sage3: accent.withValues(alpha: 0.18),
      ink0: const Color(0xFFF7F8FB),
      ink1: const Color(0xFFE0E4EC),
      ink2: const Color(0xFFB0B8C7),
      ink3: const Color(0xFF8D96A7),
      ink4: const Color(0xFF697386),
      success: const Color(0xFF55C995),
      successTint: const Color.fromRGBO(85, 201, 149, 0.2),
      gold: const Color(0xFFE7B957),
      goldTint: const Color.fromRGBO(231, 185, 87, 0.22),
      terracotta: const Color(0xFFFF8068),
      terracottaTint: const Color.fromRGBO(255, 128, 104, 0.2),
      info: accentStrong,
      infoTint: accentStrong.withValues(alpha: 0.2),
      ai3: accent,
      ai4: accentStrong,
      ai5: _tone(accentColor, lightness: 0.72, saturation: 0.58),
      aiTint: accent.withValues(alpha: 0.2),
      glowStrength: 0.32,
    );
  }

  static Color _tone(
    Color color, {
    required double lightness,
    required double saturation,
  }) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withSaturation(saturation.clamp(0, 1))
        .withLightness(lightness.clamp(0, 1))
        .toColor();
  }

  const UiThemeColors.custom({
    required this.cream0,
    required this.cream1,
    required this.cream2,
    required this.creamShadow,
    required this.surfaceMute,
    required this.sage3,
    required this.ink0,
    required this.ink1,
    required this.ink2,
    required this.ink3,
    required this.ink4,
    required this.success,
    required this.successTint,
    required this.gold,
    required this.goldTint,
    required this.terracotta,
    required this.terracottaTint,
    required this.info,
    required this.infoTint,
    required this.ai3,
    required this.ai4,
    required this.ai5,
    required this.aiTint,
    this.sage0 = UiColors.sage0,
    this.sage1 = UiColors.sage1,
    this.sage2 = UiColors.sage2,
    this.ai1 = UiColors.ai1,
    this.ai2 = UiColors.ai2,
    this.aiG1 = UiColors.aiG1,
    this.aiG2 = UiColors.aiG2,
    this.glowStrength = UiColors.glowStrength,
  });

  final Color cream0;
  final Color cream1;
  final Color cream2;
  final Color creamShadow;
  final Color surfaceMute;
  final Color sage0;
  final Color sage1;
  final Color sage2;
  final Color sage3;
  final Color ink0;
  final Color ink1;
  final Color ink2;
  final Color ink3;
  final Color ink4;
  final Color success;
  final Color successTint;
  final Color gold;
  final Color goldTint;
  final Color terracotta;
  final Color terracottaTint;
  final Color info;
  final Color infoTint;
  final Color ai1;
  final Color ai2;
  final Color ai3;
  final Color ai4;
  final Color ai5;
  final Color aiG1;
  final Color aiG2;
  final Color aiTint;
  final double glowStrength;
}

final class UiThemeTypography {
  const UiThemeTypography({
    this.displayFontStack = UiTypography.displayFontStack,
    this.bodyFontStack = UiTypography.bodyFontStack,
    this.monoFontStack = UiTypography.monoFontStack,
    this.display = UiTypography.display,
    this.h1 = UiTypography.h1,
    this.h2 = UiTypography.h2,
    this.h3 = UiTypography.h3,
    this.lead = UiTypography.lead,
    this.body = UiTypography.body,
    this.sm = UiTypography.sm,
    this.xs = UiTypography.xs,
    this.eyebrow = UiTypography.eyebrow,
    this.mono = UiTypography.mono,
    this.trackingTightEm = UiTypography.trackingTightEm,
    this.trackingEyebrowEm = UiTypography.trackingEyebrowEm,
  });
  const UiThemeTypography.paper() : this();

  final String displayFontStack;
  final String bodyFontStack;
  final String monoFontStack;
  final double display;
  final double h1;
  final double h2;
  final double h3;
  final double lead;
  final double body;
  final double sm;
  final double xs;
  final double eyebrow;
  final double mono;
  final double trackingTightEm;
  final double trackingEyebrowEm;
}

final class UiThemeSpacing {
  const UiThemeSpacing({
    this.sp1 = UiSpacing.sp1,
    this.sp2 = UiSpacing.sp2,
    this.sp3 = UiSpacing.sp3,
    this.sp4 = UiSpacing.sp4,
    this.sp5 = UiSpacing.sp5,
    this.sp6 = UiSpacing.sp6,
    this.sp8 = UiSpacing.sp8,
    this.sp10 = UiSpacing.sp10,
    this.sp12 = UiSpacing.sp12,
    this.sp16 = UiSpacing.sp16,
  });
  const UiThemeSpacing.paper() : this();

  final double sp1;
  final double sp2;
  final double sp3;
  final double sp4;
  final double sp5;
  final double sp6;
  final double sp8;
  final double sp10;
  final double sp12;
  final double sp16;
}

final class UiThemeRadius {
  const UiThemeRadius({
    this.sm = UiRadius.sm,
    this.md = UiRadius.md,
    this.lg = UiRadius.lg,
    this.xl = UiRadius.xl,
    this.pill = UiRadius.pill,
  });
  const UiThemeRadius.paper() : this();

  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double pill;
}

final class UiThemeElevation {
  const UiThemeElevation({
    this.shadow1 = UiElevation.shadow1,
    this.shadow2 = UiElevation.shadow2,
    this.shadow3 = UiElevation.shadow3,
    this.button = UiElevation.button,
  });
  const UiThemeElevation.paper() : this();

  final List<BoxShadow> shadow1;
  final List<BoxShadow> shadow2;
  final List<BoxShadow> shadow3;
  final List<BoxShadow> button;
}

final class UiThemeMotion {
  const UiThemeMotion({
    this.easeOut = UiMotion.easeOut,
    this.fast = UiMotion.fast,
    this.medium = UiMotion.medium,
  });
  const UiThemeMotion.paper() : this();

  final Cubic easeOut;
  final Duration fast;
  final Duration medium;
}

final class UiThemeLayout {
  const UiThemeLayout({
    this.sidebarWidth = UiLayout.sidebarWidth,
    this.topbarHeight = UiLayout.topbarHeight,
  });
  const UiThemeLayout.paper() : this();

  final double sidebarWidth;
  final double topbarHeight;
}
