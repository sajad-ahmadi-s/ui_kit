import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';
import 'package:ui_kit/src/widgets/surfaces/ui_surface.dart';

final class UiValueSurface extends StatelessWidget {
  const UiValueSurface({
    required this.label,
    required this.value,
    super.key,
    this.description,
  });

  final String label;
  final String value;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return UiSurface(
      padding: EdgeInsets.all(theme.spacing.sp5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          UiText.caption(label),
          SizedBox(height: theme.spacing.sp2),
          UiText.h2(value),
          if (description != null) SizedBox(height: theme.spacing.sp2),
          if (description != null) UiText.small(description!),
        ],
      ),
    );
  }
}
