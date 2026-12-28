import 'package:ui_kit/ui_kit.dart';

enum ReferenceThemeMode {
  paper('paper', 'Paper', false),
  sand('sand', 'Sand', false),
  mist('mist', 'Mist', false),
  sage('sage', 'Sage', false),
  lavender('lavender', 'Lavender', false),
  rose('rose', 'Rose', false),
  porcelain('porcelain', 'Porcelain', false),
  midnight('midnight', 'Midnight', true),
  charcoal('charcoal', 'Charcoal', true),
  obsidian('obsidian', 'Obsidian', true);

  const ReferenceThemeMode(this.value, this.label, this.isDark);

  final String value;
  final String label;
  final bool isDark;

  String get surfaceLabel {
    return '$label ${isDark ? 'dark' : 'light'}';
  }

  UiThemeData resolve(UiThemeData paperTheme) {
    return switch (this) {
      ReferenceThemeMode.paper => paperTheme,
      ReferenceThemeMode.sand => const UiThemeData.sand(),
      ReferenceThemeMode.mist => const UiThemeData.mist(),
      ReferenceThemeMode.sage => const UiThemeData.sage(),
      ReferenceThemeMode.lavender => const UiThemeData.lavender(),
      ReferenceThemeMode.rose => const UiThemeData.rose(),
      ReferenceThemeMode.porcelain => const UiThemeData.porcelain(),
      ReferenceThemeMode.midnight => const UiThemeData.midnight(),
      ReferenceThemeMode.charcoal => const UiThemeData.charcoal(),
      ReferenceThemeMode.obsidian => const UiThemeData.obsidian(),
    };
  }
}
