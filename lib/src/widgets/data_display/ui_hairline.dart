import 'package:flutter/widgets.dart';
import 'package:ui_kit/src/theme/ui_theme.dart';

/// A one-device-pixel divider aligned with the start of the row content.
final class UiHairline extends StatelessWidget {
  const UiHairline({super.key, this.inset = 0});
  final double inset;
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(start: inset),
    child: ColoredBox(
      color: UiTheme.of(context).colors.cream2,
      child: SizedBox(
        width: double.infinity,
        height: 1 / MediaQuery.devicePixelRatioOf(context),
      ),
    ),
  );
}
