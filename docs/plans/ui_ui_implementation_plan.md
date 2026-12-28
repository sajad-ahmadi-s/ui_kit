# UI Kit implementation plan

Set `UI_KIT_ROOT` to the absolute path of the package before running the examples.

## Scope

Build `ui_kit` as a shared Flutter UI package using the extracted HTML design kit files as the source of truth:

- `docs/design/design_tokens.json`
- `docs/design/components.md`
- `docs/rules/AGENTS.md`
- `docs/rules/architecture.md`

This package provides reusable visual foundations and Flutter widgets only. It does not contain app features, business logic, state management, repositories, API access, or native platform integration.

## Architecture Interpretation

`ui_kit` is a shared Flutter package, not an app feature. Because of that:

- The package should not create `lib/features/<feature_name>/` internally.
- Consuming Ui apps must still use `lib/features/<feature_name>/` for their app features.
- The package should expose stable public API from `lib/ui_kit.dart`.
- Internal implementation should remain under `lib/src/`.
- No Cubit, Bloc, Repository, DTO, feature model, API client, storage, or app flow belongs in this package.

## Principles Applied

1. Think before coding
   - State assumptions before implementation.
   - Do not silently invent values missing from the extracted design files.
   - Push back when app-feature architecture is being misapplied to a shared UI package.

2. Simplicity first
   - Use `static const` tokens first.
   - Avoid runtime JSON parsing.
   - Avoid code generation.
   - Avoid abstractions until repeated need is proven.

3. Surgical changes
   - Change only files needed for the current phase.
   - Do not refactor generated Flutter package files unless required.
   - Do not add unrelated dependencies.

4. Goal-driven execution
   - Every phase has explicit verification commands.
   - Each phase must pass before starting the next phase.

## Non-Goals

- No native Flutter plugin.
- No Figma integration.
- No runtime design-token registry.
- No full design-system website.
- No app-specific workflows.
- No business validation or formatting logic.
- No repository/data layer.
- No state management layer.

## Project Structure

```text
ui_kit/
├── docs/
│   ├── design/
│   │   ├── design_tokens.json
│   │   └── components.md
│   ├── plans/
│   │   └── ui_kit_implementation_plan.md
│   └── rules/
│       ├── AGENTS.md
│       └── architecture.md
├── example/
│   └── lib/
│       └── main.dart
├── lib/
│   ├── ui_kit.dart
│   └── src/
│       ├── tokens/
│       │   ├── ui_colors.dart
│       │   ├── ui_spacing.dart
│       │   ├── ui_radius.dart
│       │   ├── ui_elevation.dart
│       │   ├── ui_typography.dart
│       │   ├── ui_motion.dart
│       │   └── ui_layout.dart
│       ├── theme/
│       │   ├── ui_theme.dart
│       │   ├── ui_theme_data.dart
│       │   └── ui_theme_extension.dart
│       └── widgets/
│           ├── actions/
│           ├── avatars/
│           ├── choices/
│           ├── data_display/
│           ├── feedback/
│           ├── forms/
│           ├── icons/
│           ├── indicators/
│           ├── navigation/
│           ├── overlays/
│           ├── surfaces/
│           └── text/
├── test/
│   ├── tokens/
│   ├── theme/
│   └── widgets/
└── pubspec.yaml
```

## Phase 0 — Rules and Source Files

### Goal

Put the required rule and design reference files inside the package before implementation starts.

### Steps

1. Create documentation folders.
2. Copy extracted design files into `docs/design/`.
3. Copy rule files into `docs/rules/`.
4. Copy this plan into `docs/plans/`.

### Files

```text
docs/design/design_tokens.json
docs/design/components.md
docs/rules/AGENTS.md
docs/rules/architecture.md
docs/plans/ui_kit_implementation_plan.md
```

### Verify

```bash
cd "$UI_KIT_ROOT"

ls docs/design/design_tokens.json
ls docs/design/components.md
ls docs/rules/AGENTS.md
ls docs/rules/architecture.md
ls docs/plans/ui_kit_implementation_plan.md
flutter analyze
```

### Success Criteria

- All rule and design files exist in the package.
- No Dart implementation has been added yet.
- `flutter analyze` passes.

## Phase 1 — Minimal Package Skeleton

### Goal

Prepare a clean public export file and internal folders.

### Steps

1. Create `lib/src/tokens/`.
2. Create `lib/src/theme/`.
3. Create `lib/src/widgets/` groups.
4. Keep `lib/ui_kit.dart` as the only public export entry.
5. Do not add widgets yet.

### Verify

```bash
flutter analyze
```

### Success Criteria

- Folder structure exists.
- `lib/ui_kit.dart` exists.
- No speculative implementation exists.
- `flutter analyze` passes.

## Phase 2 — Color Tokens

### Goal

Add exact color values from the extracted HTML design tokens.

### Source Values

Use values from `design_tokens.json` categories:

- surfaces
- primary ink/accent
- text ramp
- semantic colors
- AI/accent spectrum
- tint colors

### Steps

1. Create `lib/src/tokens/ui_colors.dart`.
2. Add only `static const Color` values.
3. Preserve source token naming in comments where useful.
4. Do not add theme logic yet.
5. Do not resolve all modes yet; start with base tokens only.

### Tests

Create:

```text
test/tokens/ui_colors_test.dart
```

Test exact values for key colors.

### Verify

```bash
flutter test test/tokens/ui_colors_test.dart
flutter analyze
```

### Success Criteria

- Base colors match extracted values.
- No widgets added.
- No theme abstraction added.
- Tests pass.
- `flutter analyze` passes.

## Phase 3 — Spacing, Radius, Elevation, Motion, and Layout Tokens

### Goal

Add exact numeric design measurements used across the package.

### Source Values

Use values from `design_tokens.json` categories:

- spacing
- radius
- shadow/elevation
- motion
- layout

### Steps

1. Create `ui_spacing.dart`.
2. Create `ui_radius.dart`.
3. Create `ui_elevation.dart`.
4. Create `ui_motion.dart`.
5. Create `ui_layout.dart`.
6. Use plain constants and simple Flutter values.
7. Preserve raw CSS shadow strings in comments if Flutter approximation is required.

### Tests

Create:

```text
test/tokens/ui_spacing_test.dart
test/tokens/ui_radius_test.dart
test/tokens/ui_motion_test.dart
test/tokens/ui_layout_test.dart
```

### Verify

```bash
flutter test test/tokens
flutter analyze
```

### Success Criteria

- Spacing values match extracted pixels.
- Radius values match extracted pixels.
- Motion durations match extracted seconds.
- Layout constants match extracted pixels.
- Elevation approximations are documented.
- Tests pass.
- `flutter analyze` passes.

## Phase 4 — Typography Tokens

### Goal

Add exact typography sizes, tracking, weights, and font-family intent.

### Source Values

Use `design_tokens.json` typography values:

- display family
- body family
- mono family
- font sizes
- letter spacing

### Assumption

First pass uses Flutter/system font fallback. Do not bundle WOFF2 fonts yet.

### Steps

1. Create `ui_typography.dart`.
2. Add font-family constants as strings.
3. Add font-size constants.
4. Add letter-spacing constants.
5. Add common weight constants only if needed.
6. Do not add custom font assets in this phase.

### Tests

Create:

```text
test/tokens/ui_typography_test.dart
```

### Verify

```bash
flutter test test/tokens/ui_typography_test.dart
flutter analyze
```

### Success Criteria

- Typography token values match extracted values.
- Font asset handling is not introduced yet.
- Tests pass.
- `flutter analyze` passes.

## Phase 5 — Theme Bridge

### Goal

Create the minimal Flutter theme bridge using the token files.

### Scope

Start with the default visual mode only.

### Steps

1. Create `ui_theme_data.dart`.
2. Create `ui_theme_extension.dart` only if needed for Flutter theme integration.
3. Create `ui_theme.dart` as an inherited/theme wrapper only if needed.
4. Expose the default visual mode.
5. Do not add UI for switching modes.
6. Do not implement all extracted modes yet.

### Tests

Create:

```text
test/theme/ui_theme_data_test.dart
test/theme/ui_theme_test.dart
```

### Verify

```bash
flutter test test/theme
flutter analyze
```

### Success Criteria

- Default theme data exists.
- Widgets can read theme data in tests.
- No app-level theme management exists.
- Tests pass.
- `flutter analyze` passes.

## Phase 6 — Text Rendering Widgets

### Goal

Add minimal reusable text rendering wrappers that apply typography tokens consistently.

### Steps

1. Add only the text variants needed by the first package examples.
2. Keep widgets stateless.
3. Do not add markdown/rich text parsing.
4. Do not add localization logic.

### Verify

```bash
flutter test test/widgets/text
flutter analyze
```

### Success Criteria

- Text styles render from tokens/theme.
- Widgets are stateless.
- No parsing or formatting logic exists.
- Tests pass.

## Phase 7 — Icon Glyph Renderer

### Goal

Render extracted SVG glyph data in Flutter.

### Steps

1. Add only glyphs needed by the first visual widgets.
2. Keep source data simple and typed.
3. Do not add an external icon package unless rendering extracted glyphs is not practical.
4. Do not migrate the full glyph set until needed.

### Verify

```bash
flutter test test/widgets/icons
flutter analyze
```

### Success Criteria

- Basic glyph rendering works.
- Size and stroke settings are respected.
- No unnecessary dependency added.
- Tests pass.

## Phase 8 — Action Widgets

### Goal

Implement the first interaction widgets for primary user actions.

### Scope

Include only:

- label-only action
- leading/trailing glyph support
- loading state
- disabled state
- primary/secondary/quiet visual styles

### Steps

1. Implement stateless public widgets where possible.
2. Keep pressed/focus behavior declarative.
3. Do not add navigation behavior.
4. Do not add analytics behavior.
5. Do not add app-specific callbacks beyond `onPressed`-style callbacks.

### Verify

```bash
flutter test test/widgets/actions
flutter analyze
```

### Success Criteria

- Actions render label, glyph, loading, and disabled states.
- Actions use tokens/theme.
- No app logic exists.
- Tests pass.

## Phase 9 — Surface Widgets

### Goal

Implement reusable visual containers.

### Scope

Include only:

- basic surface container
- title/content container
- compact value display surface
- row-like display surface

### Steps

1. Use theme surface colors.
2. Use radius and elevation tokens.
3. Keep layout slots simple.
4. Do not add data transformation logic.

### Verify

```bash
flutter test test/widgets/surfaces
flutter analyze
```

### Success Criteria

- Surfaces render slots correctly.
- Visual styling comes from tokens/theme.
- No data/business logic exists.
- Tests pass.

## Phase 10 — Form Entry Widgets

### Goal

Implement visual text-entry and selection-entry widgets.

### Scope

Include only rendering and callback plumbing.

### Steps

1. Add single-line text entry.
2. Add multi-line text entry.
3. Add select-trigger style entry if required.
4. Support label, hint, error text, disabled state, and optional glyph.
5. Do not implement validation rules.
6. Do not parse or format values.

### Verify

```bash
flutter test test/widgets/forms
flutter analyze
```

### Success Criteria

- Form entry visuals match extracted values.
- Error visual state works when provided.
- No validation logic exists.
- Tests pass.

## Phase 11 — Choice Widgets

### Goal

Implement simple controlled choice visuals.

### Scope

Include only parent-controlled state and callbacks.

### Steps

1. Add binary choice visual.
2. Add single-choice visual.
3. Add toggle-style visual.
4. Add segmented-choice visual only after simpler choice widgets pass.
5. Keep all values parent-controlled.

### Verify

```bash
flutter test test/widgets/choices
flutter analyze
```

### Success Criteria

- Choice widgets render selected/unselected states.
- Parent controls state.
- No business meaning is encoded in the package.
- Tests pass.

## Phase 12 — Feedback and Status Widgets

### Goal

Implement visual messaging and loading/status widgets.

### Scope

Include:

- inline message surface
- transient-message visual shell
- empty-state visual
- loading indicator
- skeleton placeholder
- progress visual
- small status label visual

### Steps

1. Keep widgets stateless except for small internal animations where necessary.
2. Avoid timing-sensitive tests.
3. Use semantic colors from tokens/theme.
4. Do not implement app notification queues.

### Verify

```bash
flutter test test/widgets/feedback test/widgets/indicators
flutter analyze
```

### Success Criteria

- Status and feedback visuals render correctly.
- Animations are stable in tests.
- No app-level event handling exists.
- Tests pass.

## Phase 13 — Overlay Widgets

### Goal

Implement visual overlays after basic widgets are stable.

### Scope

Include:

- dialog-style shell
- menu-style shell
- tooltip-style shell
- disclosure-style shell

### Steps

1. Keep overlay content slot-based.
2. Do not implement app routing.
3. Do not implement persistent queues.
4. Keep focus behavior simple and testable.

### Verify

```bash
flutter test test/widgets/overlays
flutter analyze
```

### Success Criteria

- Overlay shells render and close predictably.
- No routing or app flow logic exists.
- Tests pass.

## Phase 14 — Data Display Widgets

### Goal

Implement simple data-display visuals without owning data behavior.

### Scope

Include:

- row display
- key/value display
- simple tabular display
- pagination visual only if needed by consuming apps

### Steps

1. Accept already-prepared display data.
2. Do not sort, filter, fetch, or transform data.
3. Do not introduce repositories or data sources.

### Verify

```bash
flutter test test/widgets/data_display
flutter analyze
```

### Success Criteria

- Provided data renders correctly.
- No data-layer behavior exists.
- Tests pass.

## Phase 15 — Motion and Effects

### Goal

Implement only visual effects required by existing widgets.

### Scope

Include:

- loading rotation
- skeleton shimmer approximation
- subtle appearance transition if needed
- AI/accent gradient approximation

### Steps

1. Keep animations small.
2. Avoid complex CSS-only effect recreation unless required.
3. Document approximations where Flutter differs from CSS.

### Verify

```bash
flutter test test/widgets/indicators test/widgets/feedback
flutter analyze
```

### Success Criteria

- Required effects render.
- Tests are not flaky.
- CSS-only approximations are documented.

## Phase 16 — Additional Visual Modes

### Goal

Add remaining extracted visual modes only after the default mode and core widgets are stable.

### Steps

1. Add named theme factories for extracted modes.
2. Do not add persistence.
3. Do not add a mode picker to the package API unless needed by the example only.
4. Verify core widgets under all modes.

### Verify

```bash
flutter test test/theme test/widgets
flutter analyze
```

### Success Criteria

- Extracted visual modes are represented.
- Core widgets read values from the active theme.
- No widget hardcodes mode-specific colors.
- Tests pass.

## Phase 17 — Example App

### Goal

Provide a small example for visual review.

### Scope

The example should show only package visuals, not app workflows.

### Steps

1. Render token previews.
2. Render text styles.
3. Render action widgets.
4. Render form entry widgets.
5. Render surface widgets.
6. Render feedback/status widgets.
7. Render overlays only after overlay phase is complete.

### Verify

```bash
cd "$UI_KIT_ROOT"/example
flutter run

cd "$UI_KIT_ROOT"
flutter analyze
flutter test
```

### Success Criteria

- Example app runs.
- Visual review is possible.
- No app-specific logic exists.
- Tests pass.

## Phase 18 — Integration Notes for Ui Apps

### Goal

Document how Ui apps consume the package.

### File

```text
docs/integration.md
```

### Steps

1. Document path dependency usage.
2. Document import usage.
3. Document theme wrapper usage.
4. Document stable widget groups.
5. Document what belongs in app features instead of the package.

### Verify

```bash
flutter analyze
flutter test
```

### Success Criteria

- Integration instructions exist.
- Apps know what to import.
- Apps keep feature logic in their own `lib/features/<feature_name>/` trees.

## First Milestone

Implement only:

1. Phase 0 — Rules and source files
2. Phase 1 — Minimal package skeleton
3. Phase 2 — Color tokens
4. Phase 3 — Spacing, radius, elevation, motion, and layout tokens
5. Phase 4 — Typography tokens

## First Milestone Verification

```bash
cd "$UI_KIT_ROOT"
flutter test test/tokens
flutter analyze
```

## First Milestone Success Criteria

- Rule and source files are inside the package.
- Token files exist.
- Token tests verify exact extracted values.
- No widgets are implemented yet.
- No theme bridge is implemented yet.
- No app logic exists.
- `flutter test test/tokens` passes.
- `flutter analyze` passes.
