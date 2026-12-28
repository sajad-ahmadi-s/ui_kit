import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';

final class UiStatCard extends StatelessWidget {
  const UiStatCard({
    required this.label,
    required this.value,
    super.key,
    this.unit,
    this.delta,
    this.deltaUp = true,
    this.icon,
  });

  final String label;
  final String value;
  final String? unit;
  final String? delta;
  final bool deltaUp;
  final UiIconKind? icon;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final deltaColor = deltaUp ? theme.colors.success : theme.colors.terracotta;
    final deltaParts = _UiStatCardDeltaParts.from(delta);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colors.cream1,
        borderRadius: BorderRadius.circular(theme.radius.xl),
        border: Border.all(color: theme.colors.cream2),
        boxShadow: theme.elevation.shadow2,
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.colors.ink3,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                    ),
                  ),
                ),
                if (icon != null)
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: theme.colors.cream0,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: theme.colors.cream2),
                      ),
                      child: Center(
                        child: UiIcon(
                          kind: icon!,
                          size: 16,
                          stroke: 1.7,
                          color: theme.colors.ai3,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            RichText(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                children: <InlineSpan>[
                  TextSpan(
                    text: value,
                    style: TextStyle(
                      color: theme.colors.ink0,
                      fontFamily: UiTypography.interTightFontFamily,
                      package: UiTypography.fontPackage,
                      fontSize: 38,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 38 * UiTypography.trackingTightEm,
                      height: 1,
                    ),
                  ),
                  if (unit != null)
                    TextSpan(
                      text: unit,
                      style: TextStyle(
                        color: theme.colors.ink3,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
            ),
            if (delta != null) const SizedBox(height: 12),
            if (delta != null)
              Row(
                children: <Widget>[
                  UiIcon(
                    kind: deltaUp
                        ? UiIconKind.up
                        : UiIconKind.down,
                    size: 13,
                    stroke: 2.4,
                    color: deltaColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    deltaParts.leading,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: deltaColor,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (deltaParts.trailing != null) const SizedBox(width: 4),
                  if (deltaParts.trailing != null)
                    Expanded(
                      child: Text(
                        deltaParts.trailing!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: theme.colors.ink3,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  if (deltaParts.trailing == null)
                    const Expanded(child: SizedBox.shrink()),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

final class _UiStatCardDeltaParts {
  const _UiStatCardDeltaParts({required this.leading, this.trailing});

  factory _UiStatCardDeltaParts.from(String? delta) {
    final rawValue = delta?.trim() ?? '';
    final separatorIndex = rawValue.indexOf(' ');

    if (separatorIndex <= 0 || separatorIndex >= rawValue.length - 1) {
      return _UiStatCardDeltaParts(leading: rawValue, trailing: null);
    }

    return _UiStatCardDeltaParts(
      leading: rawValue.substring(0, separatorIndex),
      trailing: rawValue.substring(separatorIndex + 1).trimLeft(),
    );
  }

  final String leading;
  final String? trailing;
}
