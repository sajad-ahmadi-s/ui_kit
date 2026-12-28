import 'package:flutter/widgets.dart';
import 'package:ui_kit/ui_kit.dart';

final class ReferenceCodeCard extends StatelessWidget {
  const ReferenceCodeCard({
    required this.title,
    required this.lines,
    super.key,
  });

  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colors.cream1,
        borderRadius: BorderRadius.circular(theme.radius.lg),
        border: Border.all(color: theme.colors.cream2),
        boxShadow: theme.elevation.shadow1,
      ),
      child: Padding(
        padding: EdgeInsets.all(theme.spacing.sp5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: TextStyle(
                color: theme.colors.ink0,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: theme.spacing.sp4),
            for (final line in lines)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: UiText.mono(line, color: theme.colors.ink2),
              ),
          ],
        ),
      ),
    );
  }
}
