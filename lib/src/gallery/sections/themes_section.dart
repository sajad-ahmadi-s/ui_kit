import '../reference_primitives/reference_grid.dart';
import '../reference_primitives/reference_section.dart';
import '../reference_primitives/reference_token_swatch.dart';
import '../reference_theme_controller.dart';

import 'package:material_ui/material_ui.dart';
import 'package:ui_kit/ui_kit.dart';

final class ThemesSection extends StatelessWidget {
  const ThemesSection({
    required this.activeMode,
    required this.number,
    required this.paper,
    required this.onModeChanged,
    super.key,
  });

  final UiThemeData paper;
  final ReferenceThemeMode activeMode;
  final String number;
  final ValueChanged<ReferenceThemeMode> onModeChanged;

  @override
  Widget build(BuildContext context) {
    return ReferenceSection(
      number: number,
      title: 'Themes',
      lead: 'Theme cards mirror the HTML reference modes: seven light surfaces and three dark surfaces.',
      child: ReferenceGrid(
        minItemWidth: 220,
        children: <Widget>[
          for (final mode in ReferenceThemeMode.values)
            _ThemeCard(
              paper: paper,
              mode: mode,
              selected: activeMode == mode,
              onPressed: () => onModeChanged(mode),
            ),
        ],
      ),
    );
  }
}

final class _ThemeCard extends StatelessWidget {
  const _ThemeCard({
    required this.mode,
    required this.paper,
    required this.selected,
    required this.onPressed,
  });

  final UiThemeData paper;
  final ReferenceThemeMode mode;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final colors = mode.resolve(paper).colors;

    return Semantics(
      button: true,
      selected: selected,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onPressed,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.cream0,
              borderRadius: BorderRadius.circular(theme.radius.lg),
              border: Border.all(
                color: selected ? theme.colors.ai4 : theme.colors.cream2,
              ),
              boxShadow: selected
                  ? theme.elevation.shadow2
                  : theme.elevation.shadow1,
            ),
            child: Padding(
              padding: EdgeInsets.all(theme.spacing.sp4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          mode.label,
                          style: TextStyle(
                            color: colors.ink0,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (selected)
                        UiIcon(
                          kind: UiIconKind.checkCircle,
                          color: theme.colors.ai4,
                        ),
                    ],
                  ),
                  SizedBox(height: theme.spacing.sp1),
                  Text(
                    mode.isDark ? 'Dark mode' : 'Light mode',
                    style: TextStyle(color: colors.ink3, fontSize: 12.5),
                  ),
                  SizedBox(height: theme.spacing.sp4),
                  SizedBox(
                    height: 72,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.cream1,
                        borderRadius: BorderRadius.circular(theme.radius.md),
                        border: Border.all(color: colors.cream2),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(theme.spacing.sp3),
                        child: Row(
                          children: <Widget>[
                            _ThemeDot(color: colors.cream0),
                            _ThemeDot(color: colors.surfaceMute),
                            _ThemeDot(color: colors.ink0),
                            _ThemeDot(color: colors.ai3),
                            _ThemeDot(color: colors.ai4),
                            _ThemeDot(color: colors.ai5),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: theme.spacing.sp4),
                  UiText.mono(
                    '--cream-0 ${referenceFormatColorValue(colors.cream0)}',
                    color: colors.ink2,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _ThemeDot extends StatelessWidget {
  const _ThemeDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 6),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: const Color(0x26000000)),
          ),
          child: const SizedBox(height: 34),
        ),
      ),
    );
  }
}
