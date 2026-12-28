import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiSpectrumText extends StatelessWidget {
  const UiSpectrumText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final textDirection = Directionality.of(context);
    final textScaler = MediaQuery.textScalerOf(context);
    final textStyle = _spectrumTextStyle(
      defaultStyle: DefaultTextStyle.of(context).style,
      style: style,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : double.infinity;
        final textPainter = _spectrumTextPainter(
          text: text,
          style: textStyle,
          textAlign: textAlign,
          textDirection: textDirection,
          textScaler: textScaler,
          maxLines: maxLines,
          overflow: overflow,
        )..layout(maxWidth: maxWidth);
        final size = Size(textPainter.width, textPainter.height);

        return Semantics(
          label: text,
          child: SizedBox(
            width: size.width,
            height: size.height,
            child: CustomPaint(
              painter: _UiSpectrumTextPainter(
                text: text,
                style: textStyle,
                textAlign: textAlign,
                textDirection: textDirection,
                textScaler: textScaler,
                maxLines: maxLines,
                overflow: overflow,
                colors: <Color>[
                  theme.colors.ai3,
                  theme.colors.ai4,
                  theme.colors.ai5,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

TextStyle _spectrumTextStyle({
  required TextStyle defaultStyle,
  required TextStyle? style,
}) {
  final mergedStyle = defaultStyle.merge(style);
  final height = mergedStyle.height;
  final effectiveHeight = height != null && height < 1 ? 1.0 : height;

  if (mergedStyle.foreground != null) {
    return mergedStyle.copyWith(
      foreground: Paint()..color = const Color(0xFFFFFFFF),
      height: effectiveHeight,
      shadows: const <Shadow>[],
    );
  }

  return mergedStyle.copyWith(
    color: const Color(0xFFFFFFFF),
    height: effectiveHeight,
    shadows: const <Shadow>[],
  );
}

TextPainter _spectrumTextPainter({
  required String text,
  required TextStyle style,
  required TextDirection textDirection,
  required TextScaler textScaler,
  required TextAlign? textAlign,
  required int? maxLines,
  required TextOverflow? overflow,
}) {
  return TextPainter(
    text: TextSpan(text: text, style: style),
    textAlign: textAlign ?? TextAlign.start,
    textDirection: textDirection,
    textScaler: textScaler,
    maxLines: maxLines,
    textWidthBasis: TextWidthBasis.longestLine,
    ellipsis: overflow == TextOverflow.ellipsis ? '\u2026' : null,
  );
}

final class _UiSpectrumTextPainter extends CustomPainter {
  const _UiSpectrumTextPainter({
    required this.text,
    required this.style,
    required this.textDirection,
    required this.textScaler,
    required this.colors,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  final String text;
  final TextStyle style;
  final TextAlign? textAlign;
  final TextDirection textDirection;
  final TextScaler textScaler;
  final int? maxLines;
  final TextOverflow? overflow;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final gradientStyle = style.copyWith(
      foreground: Paint()
        ..shader = LinearGradient(
          colors: colors,
          stops: const <double>[0, 0.46, 0.86],
        ).createShader(Offset.zero & size),
      shadows: const <Shadow>[],
    );
    final textPainter = _spectrumTextPainter(
      text: text,
      style: gradientStyle,
      textAlign: textAlign,
      textDirection: textDirection,
      textScaler: textScaler,
      maxLines: maxLines,
      overflow: overflow,
    )..layout(maxWidth: size.width);

    textPainter.paint(canvas, Offset.zero);
  }

  @override
  bool shouldRepaint(covariant _UiSpectrumTextPainter oldDelegate) {
    return text != oldDelegate.text ||
        style != oldDelegate.style ||
        textAlign != oldDelegate.textAlign ||
        textDirection != oldDelegate.textDirection ||
        textScaler != oldDelegate.textScaler ||
        maxLines != oldDelegate.maxLines ||
        overflow != oldDelegate.overflow ||
        !_hasSameColors(oldDelegate.colors);
  }

  bool _hasSameColors(List<Color> otherColors) {
    if (colors.length != otherColors.length) {
      return false;
    }

    for (var index = 0; index < colors.length; index += 1) {
      if (colors[index] != otherColors[index]) {
        return false;
      }
    }

    return true;
  }
}
