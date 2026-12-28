import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';

enum _UiTextVariant { display, h1, h2, h3, body, small, caption, eyebrow, mono }

final class UiText extends StatelessWidget {
  const UiText.display(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : _variant = _UiTextVariant.display;

  const UiText.h1(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : _variant = _UiTextVariant.h1;

  const UiText.h2(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : _variant = _UiTextVariant.h2;

  const UiText.h3(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : _variant = _UiTextVariant.h3;

  const UiText.body(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : _variant = _UiTextVariant.body;

  const UiText.small(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : _variant = _UiTextVariant.small;

  const UiText.caption(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : _variant = _UiTextVariant.caption;

  const UiText.eyebrow(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : _variant = _UiTextVariant.eyebrow;

  const UiText.mono(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : _variant = _UiTextVariant.mono;

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final _UiTextVariant _variant;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final typography = theme.typography;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final displayFontFamily = isRtl
        ? UiTypography.rtlFontFamily
        : UiTypography.interTightFontFamily;
    final textStyle = switch (_variant) {
      _UiTextVariant.display => TextStyle(
        color: color ?? theme.colors.ink0,
        fontFamily: displayFontFamily,
        package: UiTypography.fontPackage,
        fontSize: typography.display,
        fontWeight: FontWeight.w600,
        letterSpacing: typography.display * typography.trackingTightEm,
      ),
      _UiTextVariant.h1 => TextStyle(
        color: color ?? theme.colors.ink0,
        fontFamily: displayFontFamily,
        package: UiTypography.fontPackage,
        fontSize: typography.h1,
        fontWeight: FontWeight.w600,
        letterSpacing: typography.h1 * typography.trackingTightEm,
      ),
      _UiTextVariant.h2 => TextStyle(
        color: color ?? theme.colors.ink0,
        fontFamily: displayFontFamily,
        package: UiTypography.fontPackage,
        fontSize: typography.h2,
        fontWeight: FontWeight.w600,
        letterSpacing: typography.h2 * typography.trackingTightEm,
      ),
      _UiTextVariant.h3 => TextStyle(
        color: color ?? theme.colors.ink0,
        fontFamily: displayFontFamily,
        package: UiTypography.fontPackage,
        fontSize: typography.h3,
        fontWeight: FontWeight.w600,
        letterSpacing: typography.h3 * typography.trackingTightEm,
      ),
      _UiTextVariant.body => TextStyle(
        color: color ?? theme.colors.ink1,
        fontFamily: isRtl ? UiTypography.rtlFontFamily : null,
        package: isRtl ? UiTypography.fontPackage : null,
        fontSize: typography.body,
        fontWeight: FontWeight.w400,
      ),
      _UiTextVariant.small => TextStyle(
        color: color ?? theme.colors.ink2,
        fontFamily: isRtl ? UiTypography.rtlFontFamily : null,
        package: isRtl ? UiTypography.fontPackage : null,
        fontSize: typography.sm,
        fontWeight: FontWeight.w400,
      ),
      _UiTextVariant.caption => TextStyle(
        color: color ?? theme.colors.ink3,
        fontFamily: isRtl ? UiTypography.rtlFontFamily : null,
        package: isRtl ? UiTypography.fontPackage : null,
        fontSize: typography.xs,
        fontWeight: FontWeight.w400,
      ),
      _UiTextVariant.eyebrow => TextStyle(
        color: color ?? theme.colors.ink3,
        fontFamily: isRtl ? UiTypography.rtlFontFamily : null,
        package: isRtl ? UiTypography.fontPackage : null,
        fontSize: typography.eyebrow,
        fontWeight: FontWeight.w600,
        letterSpacing: typography.eyebrow * typography.trackingEyebrowEm,
      ),
      _UiTextVariant.mono => TextStyle(
        color: color ?? theme.colors.ink1,
        fontFamily: UiTypography.jetBrainsMonoFontFamily,
        package: UiTypography.fontPackage,
        fontSize: typography.mono,
        fontWeight: FontWeight.w400,
      ),
    };

    return Text(
      _variant == _UiTextVariant.eyebrow ? text.toUpperCase() : text,
      style: textStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
