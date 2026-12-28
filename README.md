# UI Kit for Flutter

Reusable Flutter components, theme tokens, animated icons and an interactive gallery. The [Tsuishin messenger](https://github.com/sajad-ahmadi-s/tsuishin) uses the kit for its Paper interface.

## Try the gallery

Use Flutter 3.47+ and Dart 3.13+. The example supports web and macOS.

```sh
git clone https://github.com/sajad-ahmadi-s/ui_kit.git
cd ui_kit
flutter pub get
flutter analyze
flutter test
cd example
flutter pub get
flutter run -d chrome
```

The optional `package:ui_kit/gallery.dart` library provides preview layouts and theme controls. Import Material host widgets from `package:material_ui/material_ui.dart`. Application data, storage and navigation belong in the host app.

## Offline browser gallery

From `example/`, build the web gallery and package it as a single HTML file. Generated web builds are excluded from Git.

```sh
flutter build web --no-web-resources-cdn --output "$(cd .. && pwd)/web"
python3 tool/package_standalone.py ../web ../web/standalone.html
```

## Documentation

- [Integration guide](docs/integration.md)
- [Component design notes](docs/design/components.md)
- [Design tokens](docs/design/design_tokens.json)

## Animated icons

Use a parent button for interaction and accessibility. Pass its current state
to the icon. Each icon accepts optional `size`, `color` and `duration` values.

| Transition | Widget |
| --- | --- |
| Menu to close | `UiMenuCloseIcon(isOpen: open)` |
| Plus to close | `UiPlusCloseIcon(isOpen: open)` |
| Play to pause | `UiPlayPauseIcon(isPlaying: playing)` |
| Expand to collapse | `UiChevronIcon(expanded: expanded)` |
| Search to close | `UiSearchCloseIcon(isOpen: isOpen)` |
| Send to stop | `UiSendStopIcon(isSending: isSending)` |
| Arrow to check | `UiArrowCheckIcon(confirmed: confirmed)` |
| Visible to hidden | `UiEyeVisibilityIcon(isHidden: isHidden)` |
| Bookmark to saved | `UiBookmarkIcon(isSaved: isSaved)` |
| Heart to liked | `UiHeartIcon(isLiked: isLiked)` |

The icons follow IconTheme, respect reduced motion and support mid-animation
reversal. Open **Iconography → Animated icons** in the Flutter example or the
offline gallery. Tap any card to animate it, then tap
again to reverse it.

Configure the theme with UiThemeData, UiThemeColors.custom, UiThemeTypography
and UiThemeMotion. Keep application palettes, assets and workflows in the host.

## License

Original code is [MIT licensed](LICENSE). Inter Tight, JetBrains Mono and Vazirmatn are distributed under the [SIL Open Font License](assets/fonts/OFL.txt).
