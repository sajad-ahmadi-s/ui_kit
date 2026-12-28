import '../reference_theme_controller.dart';

import 'package:flutter/widgets.dart';
import 'package:ui_kit/ui_kit.dart';

import 'reference_theme_picker.dart';

final class ReferenceTopBar extends StatelessWidget {
  const ReferenceTopBar({
    required this.mode,
    required this.paper,
    required this.isRtl,
    required this.onModeChanged,
    required this.onDirectionChanged,
    super.key,
  });

  final UiThemeData paper;
  final ReferenceThemeMode mode;
  final bool isRtl;
  final ValueChanged<ReferenceThemeMode> onModeChanged;
  final ValueChanged<bool> onDirectionChanged;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colors.cream0.withValues(alpha: 0.94),
        border: Border(bottom: BorderSide(color: theme.colors.cream2)),
      ),
      child: _ReferenceTopBarWidth(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 720) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const ReferenceBrandLockup(),
                  SizedBox(height: theme.spacing.sp3),
                  ReferenceThemePicker(
                    paper: paper,
                    mode: mode,
                    onModeChanged: onModeChanged,
                  ),
                  SizedBox(height: theme.spacing.sp3),
                  _ReferenceDirectionToggle(
                    isRtl: isRtl,
                    onChanged: onDirectionChanged,
                  ),
                ],
              );
            }

            return Row(
              children: <Widget>[
                const ReferenceBrandLockup(),
                SizedBox(width: theme.spacing.sp5),
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: ReferenceThemePicker(
                      paper: paper,
                      mode: mode,
                      onModeChanged: onModeChanged,
                    ),
                  ),
                ),
                SizedBox(width: theme.spacing.sp4),
                _ReferenceDirectionToggle(
                  isRtl: isRtl,
                  onChanged: onDirectionChanged,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

final class _ReferenceDirectionToggle extends StatelessWidget {
  const _ReferenceDirectionToggle({
    required this.isRtl,
    required this.onChanged,
  });

  final bool isRtl;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return DefaultTextStyle.merge(
      style: const TextStyle(
        fontFamily: UiTypography.rtlFontFamily,
        package: UiTypography.fontPackage,
      ),
      child: UiToggle(
        value: isRtl,
        label: isRtl ? 'راست‌به‌چپ' : 'چپ‌به‌راست',
        onChanged: onChanged,
      ),
    );
  }
}

final class ReferenceBrandLockup extends StatelessWidget {
  const ReferenceBrandLockup({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        UiIcon(kind: UiIconKind.sparkle, size: 28),
        SizedBox(width: theme.spacing.sp3),
        Text(
          Directionality.of(context) == TextDirection.rtl
              ? 'کیت رابط کاربری'
              : 'UI Kit',
          style: TextStyle(
            color: theme.colors.ink0,
            fontFamily: isRtl
                ? UiTypography.rtlFontFamily
                : UiTypography.interTightFontFamily,
            package: UiTypography.fontPackage,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
        ),
        SizedBox(width: theme.spacing.sp3),
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: theme.colors.cream2),
            borderRadius: BorderRadius.circular(theme.radius.pill),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 9),
            child: Text(
              Directionality.of(context) == TextDirection.rtl
                  ? 'راهنمای طراحی'
                  : 'DESIGN KIT',
              style: TextStyle(
                color: theme.colors.ink3,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.6,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

final class _ReferenceTopBarWidth extends StatelessWidget {
  const _ReferenceTopBarWidth({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = width < 720 ? 20.0 : 40.0;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 12,
          ),
          child: child,
        ),
      ),
    );
  }
}
