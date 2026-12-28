import '../reference_theme_controller.dart';

import 'package:material_ui/material_ui.dart';
import 'package:ui_kit/ui_kit.dart';

final class ReferenceThemePicker extends StatelessWidget {
  const ReferenceThemePicker({
    required this.mode,
    required this.paper,
    required this.onModeChanged,
    super.key,
  });

  final UiThemeData paper;
  final ReferenceThemeMode mode;
  final ValueChanged<ReferenceThemeMode> onModeChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          for (final item in ReferenceThemeMode.values)
            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: ReferenceThemeSwatchButton(
                paper: paper,
                mode: item,
                selected: mode == item,
                onPressed: () => onModeChanged(item),
              ),
            ),
        ],
      ),
    );
  }
}

final class ReferenceThemeSwatchButton extends StatelessWidget {
  const ReferenceThemeSwatchButton({
    required this.mode,
    required this.paper,
    required this.selected,
    required this.onPressed,
    super.key,
  });

  final UiThemeData paper;
  final ReferenceThemeMode mode;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final preview = mode.resolve(paper).colors;

    return Semantics(
      button: true,
      selected: selected,
      label: '${mode.label} theme',
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onPressed,
          child: AnimatedContainer(
            duration: theme.motion.fast,
            curve: theme.motion.easeOut,
            padding: EdgeInsets.fromLTRB(6, 5, selected ? 11 : 6, 5),
            decoration: BoxDecoration(
              color: selected ? theme.colors.cream1 : const Color(0x00000000),
              border: Border.all(
                color: selected ? theme.colors.ai4 : theme.colors.cream2,
              ),
              borderRadius: BorderRadius.circular(theme.radius.pill),
              boxShadow: selected
                  ? <BoxShadow>[
                      BoxShadow(
                        color: theme.colors.aiTint,
                        spreadRadius: 3,
                        blurRadius: 0,
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ReferenceThemePreviewSwatch(colors: preview),
                if (selected) SizedBox(width: theme.spacing.sp2),
                if (selected)
                  Text(
                    mode.label,
                    style: TextStyle(
                      color: theme.colors.ink1,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final class ReferenceThemePreviewSwatch extends StatelessWidget {
  const ReferenceThemePreviewSwatch({required this.colors, super.key});

  final UiThemeColors colors;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return SizedBox.square(
      dimension: 18,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.cream0,
          border: Border.all(color: theme.colors.creamShadow),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Align(
          alignment: Alignment.bottomRight,
          child: SizedBox.square(
            dimension: 8,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(theme.radius.pill),
                gradient: LinearGradient(
                  colors: <Color>[colors.ai3, colors.ai4, colors.ai5],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
