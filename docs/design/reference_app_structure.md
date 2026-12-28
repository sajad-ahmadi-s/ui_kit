# UI Kit Gallery

The example app presents reusable components with sample data. Import `package:ui_kit/gallery.dart` for the optional gallery shell and `package:ui_kit/ui_kit.dart` for application widgets.

## Reference Page Order

1. Sticky top bar
2. Hero
3. 01 - Color tokens
4. 02 - Typography
5. 03 - Space, radius & elevation
6. 04 - Components
7. 05 - Iconography
8. 06 - Themes
9. 07 - For developers
10. Footer

## Project Structure

```text
example/lib/
├── main.dart
└── src/
    ├── reference_primitives/
    └── sections/
```

The example supplies the sample content. The shared shell in `lib/src/gallery/` provides the top bar, theme controls, layout, and footer. The default heading is “UI Kit Gallery”. A host can supply its own brand and localized title.

## Preview behavior

The top bar stays visible while the catalog scrolls. Use it to select a theme or change text direction. Each interactive example owns its local preview state. The gallery requires no account, backend, or application data.
