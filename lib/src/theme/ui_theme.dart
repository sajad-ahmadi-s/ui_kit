import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme_data.dart';

final class UiTheme extends InheritedWidget {
  const UiTheme({required this.data, required super.child, super.key});

  final UiThemeData data;

  static UiThemeData? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<UiTheme>()?.data;
  }

  static UiThemeData of(BuildContext context) {
    final data = maybeOf(context);
    if (data != null) {
      return data;
    }

    throw FlutterError(
      'UiTheme.of() called with a context that does not contain an '
      'UiTheme. Wrap your widget tree with UiTheme.',
    );
  }

  @override
  bool updateShouldNotify(UiTheme oldWidget) {
    return data != oldWidget.data;
  }
}
