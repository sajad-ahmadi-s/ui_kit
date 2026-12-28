# UI Kit integration guide

## Purpose

Use `ui_kit` to share Flutter widgets, themes, tokens, fonts, icons, and visual effects across applications.

App features, workflows, routing, state management, repositories, validation, and business rules stay inside each consuming app.

## Add the package

Use a local path dependency during local development while the apps and package
live next to each other:

```yaml
dependencies:
  ui_kit:
    path: ../ui_kit
```

Use a git dependency when consuming `ui_kit` from another app repository:

```yaml
dependencies:
  ui_kit:
    git:
      url: https://github.com/sajad-ahmadi-s/ui_kit.git
```

## Import the package

Import the public package entry point:

```dart
import 'package:ui_kit/ui_kit.dart';
```

Do not import from `package:ui_kit/src/...`.

## Wrap the app with UiTheme

Wrap app content with `UiTheme` and use the production default theme data:

```dart
import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart';

class UiApp extends StatelessWidget {
  const UiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return UiTheme(
      data: const UiThemeData.paper(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const AppHomePage(),
      ),
    );
  }
}
```

Use the consuming app's normal routing and `MaterialApp` setup. `UiTheme` only provides package visual values to `ui_kit` widgets.

## Production visual mode

Use `UiThemeData.paper()` as the production default for now.

Additional visual modes are available as passive theme factories. They exist for review and future design/product decisions. Apps should not add dark-mode switching, persistence, or app-level mode toggles unless product/design explicitly asks for it.

Current public theme factories:

- `UiThemeData.paper()`
- `UiThemeData.sand()`
- `UiThemeData.mist()`
- `UiThemeData.sage()`
- `UiThemeData.lavender()`
- `UiThemeData.rose()`
- `UiThemeData.porcelain()`
- `UiThemeData.midnight()`
- `UiThemeData.charcoal()`
- `UiThemeData.obsidian()`

## Fonts and assets

`ui_kit` owns shared visual assets:

```text
assets/fonts/
assets/images/
assets/icons/
```

Consuming apps should not duplicate Ui fonts, icons, or logo assets unless there is a product-specific reason.

The logo asset is registered by the package and can be loaded from an app when needed:

```dart
Image.asset(
  'assets/images/ui.png',
  package: 'ui_kit',
)
```

## Available widget groups

Use `lib/ui_kit.dart` as the source of truth for public API. Do not reach into `lib/src/`.

### Tokens

Use for exact visual values when composing app-owned widgets.

Examples:
- `UiColors`
- `UiSpacing`
- `UiRadius`

### Theme

Use to provide and read Ui visual values.

Examples:
- `UiTheme`
- `UiThemeData`

### Text

Use for package typography styles.

Examples:
- `UiText`

### Icons

Use for package icon glyphs.

Examples:
- `UiIcon`
- `UiIconKind`

### Actions

Use for primary, secondary, quiet, gold, and danger actions.

Examples:
- `UiAction`
- `UiIconButton`

### Surfaces

Use for visual containers and value cards.

Examples:
- `UiSurface`
- `UiContentSurface`
- `UiValueSurface`

### Forms

Use for visual form controls.

Examples:
- `UiTextEntry`
- `UiPasswordEntry`
- `UiTextArea`
- `UiSelect`

### Choices

Use for boolean, single-choice, and segmented controls.

Examples:
- `UiCheckbox`
- `UiRadio`
- `UiSegmentedChoice`

### Status / Badges

Use for compact labels, badges, and removable tags.

Examples:
- `UiPill`
- `UiCountBadge`
- `UiTag`

### Avatars

Use for person initials, images, and avatar stacks.

Examples:
- `UiAvatar`
- `UiAvatarGroup`
- `UiAvatarPerson`

### Feedback

Use for inline messages, empty states, toast shells, and status labels.

Examples:
- `UiInlineMessage`
- `UiEmptyState`
- `UiStatusLabel`

### Indicators

Use for loading, progress, and skeleton states.

Examples:
- `UiLoadingIndicator`
- `UiProgressBar`
- `UiSkeleton`

### Overlays

Use for visual overlay shells and tooltip behavior.

Examples:
- `UiDialogShell`
- `UiMenuShell`
- `UiTooltip`

### Navigation

Use for package tab controls.

Examples:
- `UiTabs`
- `UiTabItem`

### Data Display

Use for rows, tables, lists, key-value values, pagination, and stats.

Examples:
- `UiListItem`
- `UiTable`
- `UiKeyValueList`

### Effects

Use for package-owned motion and spectrum visuals.

Examples:
- `UiFadeIn`
- `UiSpectrumGradient`

### Cards

Use `UiContentSurface` to group related content, `UiKeyValueList` for labeled values, and `UiStatCard` for a single metric. See [Composing cards](design/chat_cards.md).

## Usage examples

### Action

```dart
UiAction.primary(
  label: 'Continue',
  onPressed: onContinue,
)
```

### Text

```dart
const UiText.h2('Project overview')
```

### Form entry

```dart
UiTextEntry(
  label: 'Project',
  placeholder: 'Search projects',
  onChanged: onQueryChanged,
)
```

For a password with an animated visibility control, supply localized action labels.

```dart
UiPasswordEntry(
  label: 'Password',
  controller: passwordController,
  showPasswordLabel: 'Show password',
  hidePasswordLabel: 'Hide password',
)
```

### Avatar group

```dart
UiAvatarGroup(
  people: const [
    UiAvatarPerson(name: 'Sam Carter'),
    UiAvatarPerson(name: 'Dana Noor'),
  ],
)
```

## App ownership boundaries

| Belongs in ui_kit | Belongs in consuming apps |
|---|---|
| design tokens | feature pages |
| theme data | routing |
| fonts/icons/logo | Cubits/Blocs |
| visual widgets | repositories |
| visual effects | API calls |
| reference example app | validation/business rules |

Keep product terminology, feature models, and workflows in the consuming application.

## Feature-first app structure

Consuming apps still follow the app architecture:

```text
lib/features/<feature_name>/
```

Example:

```text
lib/features/project_list/
|-- project_list.dart
|-- cubit/
|-- data/
|-- logic/
|-- models/
|-- view/
`-- widgets/
```

Feature widgets and pages can compose `ui_kit` widgets, but feature logic stays inside the app feature.

## What not to do

- Do not import from `package:ui_kit/src/...`.
- Do not copy token values into apps.
- Do not hardcode Ui colors, spacing, radius, shadows, or typography when a package token/widget exists.
- Do not duplicate fonts, icons, or logo assets in each app.
- Do not put app business logic into `ui_kit`.
- Do not add app-specific flows to `ui_kit`.
- Do not add theme switching or dark-mode persistence unless product/design asks for it.
- Do not create one-off app widgets in `ui_kit` unless they are truly shared across apps.

## Validation

Run package validation:

```bash
flutter analyze
flutter test
```

Run the example app for visual review:

```bash
cd example
flutter run
```

For macOS visual review:

```bash
cd example
flutter run -d macos
```

## Migration checklist

- [ ] Add `ui_kit` dependency.
- [ ] Import `package:ui_kit/ui_kit.dart`.
- [ ] Wrap app content with `UiTheme`.
- [ ] Use `UiThemeData.paper()` as default.
- [ ] Replace hardcoded colors with package tokens/theme values.
- [ ] Replace duplicated UI controls with `ui_kit` widgets.
- [ ] Keep feature logic inside app `lib/features/...`.
- [ ] Run `flutter analyze`.
- [ ] Run `flutter test`.
