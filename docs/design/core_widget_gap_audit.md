# Core Widget Gap Audit (Reference App Start Through DATA DISPLAY)

| Reference item | Current location | Core package widget exists? | Action |
|---|---|---:|---|
| App shell wrappers (`ReferenceTopBar`, `ReferenceHero`, `ReferenceFooter`, `ReferencePageWidth`) | `example/lib/src/reference_shell/` and `example/lib/src/reference_app.dart` | no | Keep example-only |
| Section/Subsection/Demo/Grid/TokenSwatch primitives | `example/lib/src/reference_primitives/` | no | Keep example-only |
| Button | `lib/src/widgets/actions/ui_action.dart` | yes (partial) | Promote to package (add `gold` and `danger` variants) |
| IconButton | example-only preview in `components_section.dart` | no | Promote to package |
| Segmented | `lib/src/widgets/choices/ui_segmented_choice.dart` | yes | Already package-level |
| Pill | mixed (`UiStatusLabel` + example-only preview) | partial | Promote to package |
| CountBadge | example-only preview in `components_section.dart` | no | Promote to package |
| Tag | example-only preview in `components_section.dart` | no | Promote to package |
| Avatar | example-only preview in `components_section.dart` | no | Promote to package |
| AvatarGroup | example-only preview in `components_section.dart` | no | Promote to package |
| Input | `lib/src/widgets/forms/ui_text_entry.dart` | yes | Already package-level |
| Select | `lib/src/widgets/forms/ui_select_entry.dart` (trigger only) | partial | Promote to package |
| Textarea | `lib/src/widgets/forms/ui_text_area.dart` | yes | Already package-level |
| Checkbox | `lib/src/widgets/choices/ui_checkbox.dart` | yes | Already package-level |
| Radio | `lib/src/widgets/choices/ui_radio.dart` | yes | Already package-level |
| Toggle | `lib/src/widgets/choices/ui_toggle.dart` | yes | Already package-level |
| Slider | example-only preview in `components_section.dart` | no | Promote to package |
| Stepper | example-only preview in `components_section.dart` | no | Promote to package |
| StatCard | example-only preview in `components_section.dart` | no | Promote to package |
| Ring | example-only preview in `components_section.dart` | no | Promote to package |
| ProgressBar | `lib/src/widgets/indicators/ui_progress_bar.dart` | yes | Already package-level |
| ListItem | `UiDataRow` used as visual equivalent | partial | Promote to package (thin wrapper) |
| KeyValue | `lib/src/widgets/data_display/ui_key_value.dart` | yes | Already package-level |
| Pagination | `lib/src/widgets/data_display/ui_pagination.dart` | yes | Already package-level |
| Spinner | `lib/src/widgets/indicators/ui_loading_indicator.dart` | yes | Already package-level |
| Skeleton | `lib/src/widgets/indicators/ui_skeleton.dart` | yes | Already package-level |
| Table | `lib/src/widgets/data_display/ui_table.dart` | yes | Already package-level |

## Data Display Audit

| Reference item | Current implementation | Should be package-level? | Action |
|---|---|---:|---|
| StatCard | `lib/src/widgets/data_display/ui_stat_card.dart` + `example/lib/src/sections/components_section.dart` usage | yes | Already package-level, styling updated |
| Ring / ProgressBar | `lib/src/widgets/indicators/ui_progress_ring.dart` and `lib/src/widgets/indicators/ui_progress_bar.dart`; example composes them in `_RingProgressTile` | yes | Already package-level, styling updated |
| ListItem | `lib/src/widgets/data_display/ui_list_item.dart` owns the production row and icon-tile visuals | yes | Package-level fix applied; duplicate preview icon removed |
| KeyValue | `lib/src/widgets/data_display/ui_key_value.dart` + `UiKeyValueList` | yes | Already package-level, behavior updated |
| Pagination | `lib/src/widgets/data_display/ui_pagination.dart` | yes | Already package-level, behavior updated |
| Spinner / Skeleton | `lib/src/widgets/indicators/ui_loading_indicator.dart` and `lib/src/widgets/indicators/ui_skeleton.dart` | yes | Already package-level, behavior updated |
| Table | `lib/src/widgets/data_display/ui_table.dart` | yes | Already package-level |

Example-only composition kept:
- `ReferenceDemoTile` wrappers and `ReferenceGrid` layout in `example/lib/src/reference_primitives/`.
- Row/tile arrangements in `example/lib/src/sections/components_section.dart`.

## Feedback & Navigation Audit

| Reference item | Current implementation | Should be package-level? | Action |
|---|---|---:|---|
| Table/card border | `lib/src/widgets/data_display/ui_table.dart` + wrapper composition in `example/lib/src/sections/components_section.dart` | yes | Already package-level (example composition fix applied) |
| Banner / inline message | `lib/src/widgets/feedback/ui_inline_message.dart` and `_BannerPreviewStack` usage in `example/lib/src/sections/components_section.dart` | yes | Already package-level |
| Toast | `lib/src/widgets/feedback/ui_toast_shell.dart` and usage in `example/lib/src/sections/components_section.dart` | yes | Package-level fix applied |
| Tooltip behavior | `lib/src/widgets/overlays/ui_tooltip.dart` backed by Flutter `Tooltip` and usage in `example/lib/src/sections/components_section.dart` | yes | Package-level fix applied |
| Tooltip visual shell | `lib/src/widgets/overlays/ui_tooltip_shell.dart` | yes | Keep package-level visual-only shell for compatibility; it does not manage overlay behavior |
| EmptyState | `lib/src/widgets/feedback/ui_empty_state.dart` + usage in `example/lib/src/sections/components_section.dart` | yes | Package-level fix applied |
| Modal dialog shell | `lib/src/widgets/overlays/ui_dialog_shell.dart` with optional package-owned close control | yes | Package-level fix applied |
| Modal open behavior | Example `Open modal` button in `example/lib/src/sections/components_section.dart` | no | Keep example-only composition |
| Tabs | `lib/src/widgets/navigation/ui_tabs.dart` + usage in `example/lib/src/sections/components_section.dart` | yes | Package-level fix applied |
| Accordion / disclosure | `lib/src/widgets/overlays/ui_disclosure_shell.dart` + grouped composition in `example/lib/src/sections/components_section.dart` | yes | Package-level fix applied |

## Tooltip/Button Composition Rule

| Item | Current implementation | Package-level? | Action |
|---|---|---:|---|
| Button | `UiAction.secondary` in `_TooltipEmptyStatePreview` | yes | Use package-level button widget |
| Tooltip behavior | `UiTooltip` in `_TooltipEmptyStatePreview` | yes | Use Flutter native `Tooltip` behavior through the package wrapper |
| Tooltip visual shell | `UiTooltipShell` | yes | Keep visual-only; do not use for production hover/long-press behavior |
| Tooltip trigger composition | Button wrapped by `UiTooltip` in `example/lib/src/sections/components_section.dart` | no | Keep example-only composition; do not create `UiTooltipButton` until at least two production apps need the exact same behavior |

## Leftover Example-Only Widget Audit

| Example class/widget | File | Design-kit component? | Package widget exists? | Action |
|---|---|---:|---:|---|
| `UiDesignKitReferenceApp`, `_UiDesignKitReferenceAppState`, `ReferenceDesignKitPage`, `ReferencePageWidth` | `example/lib/src/reference_app.dart` | no | no | Keep example-only reference helper |
| `ReferenceTopBar`, `ReferenceBrandLockup`, `_ReferenceTopBarWidth` | `example/lib/src/reference_shell/reference_top_bar.dart` | no | no | Keep example-only reference helper |
| `ReferenceHero`, `ReferenceHeroTitle` | `example/lib/src/reference_shell/reference_hero.dart` | no | partial | Keep reference-page composition example-only; spectrum text treatment promoted as `UiSpectrumText` |
| `ReferenceThemePicker`, `ReferenceThemeSwatchButton`, `ReferenceThemePreviewSwatch` | `example/lib/src/reference_shell/reference_theme_picker.dart` | no | no | Keep example-only reference helper |
| `ReferenceFooter` | `example/lib/src/reference_shell/reference_footer.dart` | no | no | Keep example-only reference helper |
| `ReferenceGrid`, `_ReferenceGridItem` | `example/lib/src/reference_primitives/reference_grid.dart` | no | no | Keep example-only reference helper |
| `ReferenceDemoTile` | `example/lib/src/reference_primitives/reference_demo_tile.dart` | no | no | Keep example-only reference helper |
| `ReferenceSection`, `ReferenceSectionHeader`, `ReferenceSubsection` | `example/lib/src/reference_primitives/` | no | no | Keep example-only reference helper |
| `ReferenceTokenSwatch`, `referenceFormatColorValue` | `example/lib/src/reference_primitives/reference_token_swatch.dart` | no | no | Keep example-only reference helper |
| `ReferenceCodeCard`, `ReferenceMetric`, `ReferencePlaceholderTile` | `example/lib/src/reference_primitives/` | no | no | Keep example-only reference helper |
| `TypographySection`, `_TypographySpecimenRow`, `_TypographySpecimenMeta`, `_DisplaySpecimen`, `_H1Specimen`, `_LeadSpecimen`, `_EyebrowMonoSpecimen` | `example/lib/src/sections/typography_section.dart` | no | yes | Keep example-only reference helper |
| `ColorTokensSection` | `example/lib/src/sections/color_tokens_section.dart` | no | no | Keep example-only reference helper |
| `SpaceRadiusElevationSection`, `_MeasurementCards`, `_MeasurementCard`, `_SpacingCard`, `_SpacingRow`, `_RadiusCard`, `_RadiusSample`, `_ElevationCard`, `_ElevationSample` | `example/lib/src/sections/space_radius_elevation_section.dart` | no | no | Keep example-only reference helper |
| `IconographySection`, `_IconographyTile` | `example/lib/src/sections/iconography_section.dart` | no | yes | Keep example-only reference helper |
| `ThemesSection`, `_ThemeCard`, `_ThemeDot` | `example/lib/src/sections/themes_section.dart` | no | no | Keep example-only reference helper |
| `ForDevelopersSection` | `example/lib/src/sections/for_developers_section.dart` | no | no | Keep example-only reference helper |
| `ComponentsSection`, `_ComponentsSectionState` | `example/lib/src/sections/components_section.dart` | no | yes | Keep example-only composition |
| `_ActionsComponents`, `_StatusComponents`, `_FormComponents`, `_DataDisplayComponents`, `_FeedbackNavigationComponents` | `example/lib/src/sections/components_section.dart` | no | yes | Keep example-only composition |
| `_ReferenceWrap` | `example/lib/src/sections/components_section.dart` | no | no | Keep example-only composition |
| `_SliderPreview`, `_RingProgressTile`, `_KeyValuePreview`, `_SpinnerSkeletonPreview`, `_BannerPreviewStack`, `_TooltipEmptyStatePreview`, `_AccordionPreview`, `_AccordionItemId` | `example/lib/src/sections/components_section.dart` | no | yes | Keep example-only composition |
| `_AvatarGroupPreview` | `example/lib/src/sections/components_section.dart` | no | yes | Keep example-only composition |
| `_ListItemLeadingIcon` | `example/lib/src/sections/components_section.dart` | yes | yes | Remove duplicate example implementation |
| `_ModalCloseButton` | `example/lib/src/sections/components_section.dart` | yes | yes | Remove duplicate example implementation |

## Promote List

- `UiIconButton`
- `UiPill`
- `UiCountBadge`
- `UiTag`
- `UiAvatar`
- `UiAvatarGroup`
- `UiSelect`
- `UiSlider`
- `UiStepper`
- `UiStatCard`
- `UiProgressRing`
- `UiListItem`
- `UiListItem.icon` package-owned icon tile
- `UiDialogShell.onClose` package-owned close control
- `UiTooltip`
- `UiTabs`
- `UiActionVariant.gold`
- `UiActionVariant.danger`
- `UiSpectrumText`

## Deferred

- No hard defer in this pass; pagination remains package-level as-is and is not part of the promotion gap.
