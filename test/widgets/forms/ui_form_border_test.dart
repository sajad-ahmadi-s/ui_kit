import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';
import 'package:ui_kit/src/widgets/forms/ui_form_field_frame.dart';

void main() {
  test('dark input borders contrast with their field surfaces', () {
    final themes = [
      const UiThemeData.midnight(),
      const UiThemeData.charcoal(),
      const UiThemeData.obsidian(),
      UiThemeData.darkFrom(
        accentColor: const UiThemeData.sage().colors.primary,
      ),
    ];
    for (final theme in themes) {
      final foreground = formDefaultBorderColor(theme).computeLuminance();
      final background = theme.colors.cream1.computeLuminance();
      expect((foreground + .05) / (background + .05), greaterThanOrEqualTo(3));
    }
  });

  test('light input borders retain the existing color', () {
    const theme = UiThemeData.paper();
    expect(formDefaultBorderColor(theme), theme.colors.cream2);
  });
}
