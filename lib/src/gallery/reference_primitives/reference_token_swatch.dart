import 'package:flutter/widgets.dart';
import 'package:ui_kit/ui_kit.dart';

final class ReferenceTokenSwatch extends StatelessWidget {
  const ReferenceTokenSwatch({
    required this.label,
    required this.cssName,
    required this.color,
    super.key,
    this.value,
  });

  final String label;
  final String cssName;
  final Color color;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final cardBorder = BorderSide(color: theme.colors.cream2);

    return SizedBox(
      height: 164,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.cream1,
          border: Border.all(color: cardBorder.color),
          borderRadius: BorderRadius.circular(theme.radius.lg),
          boxShadow: theme.elevation.shadow1,
        ),
        child: Stack(
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(theme.radius.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: color,
                      border: Border(bottom: cardBorder),
                    ),
                    child: const SizedBox(height: 76),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(13, 11, 13, 13),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: theme.colors.ink0,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          UiText.mono(
                            cssName,
                            color: theme.colors.ink3,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          UiText.mono(
                            value ?? referenceFormatColorValue(color),
                            color: theme.colors.ink2,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: cardBorder.color,
                      width: cardBorder.width,
                    ),
                    borderRadius: BorderRadius.circular(theme.radius.lg),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String referenceFormatColorValue(Color color) {
  final argb = color.toARGB32();
  final alpha = (argb >> 24) & 0xff;
  final red = (argb >> 16) & 0xff;
  final green = (argb >> 8) & 0xff;
  final blue = argb & 0xff;

  if (alpha == 0xff) {
    return '#${red.toRadixString(16).padLeft(2, '0')}'
            '${green.toRadixString(16).padLeft(2, '0')}'
            '${blue.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }

  return 'RGBA($red,$green,$blue,${_referenceFormatAlphaValue(alpha)})';
}

String _referenceFormatAlphaValue(int alpha) {
  var value = (alpha / 255).toStringAsFixed(2);

  while (value.contains('.') && value.endsWith('0')) {
    value = value.substring(0, value.length - 1);
  }
  if (value.endsWith('.')) {
    value = value.substring(0, value.length - 1);
  }

  return value;
}
