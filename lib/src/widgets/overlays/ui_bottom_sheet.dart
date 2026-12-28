import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';
import 'package:ui_kit/src/widgets/actions/ui_icon_button.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';

/// Generic visual-only bottom sheet shell.
///
/// Callers own route presentation, scrolling policy, and close behavior.
final class UiBottomSheet extends StatelessWidget {
  const UiBottomSheet({
    required this.child,
    super.key,
    this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.footer,
    this.onClose,
    this.showHandle = true,
    this.showCloseButton = true,
    this.maxHeightFactor = 0.88,
    this.maxWidth,
    this.bodyPadding = const EdgeInsets.fromLTRB(16, 8, 16, 24),
    this.onHandleDragUpdate,
    this.onHandleDragEnd,
  }) : assert(
         maxHeightFactor > 0 && maxHeightFactor <= 1,
         'maxHeightFactor must be greater than zero and less than or equal '
         'to one.',
       ),
       assert(
         maxWidth == null || maxWidth > 0,
         'maxWidth must be greater than zero.',
       );

  final Widget child;
  final String? title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Widget? footer;
  final VoidCallback? onClose;
  final bool showHandle;
  final bool showCloseButton;
  final double maxHeightFactor;
  final double? maxWidth;
  final EdgeInsetsGeometry bodyPadding;
  final GestureDragUpdateCallback? onHandleDragUpdate;
  final GestureDragEndCallback? onHandleDragEnd;

  @override
  Widget build(BuildContext context) {
    final theme = _bottomSheetTheme(context);
    final bottomInset = MediaQuery.maybeOf(context)?.padding.bottom ?? 0.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxHeight = constraints.hasBoundedHeight
            ? constraints.maxHeight * maxHeightFactor
            : double.infinity;

        return Align(
          alignment: Alignment.bottomCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: maxWidth ?? double.infinity,
              maxHeight: maxHeight,
            ),
            child: FractionallySizedBox(
              widthFactor: 1,
              child: _UiBottomSheetPanel(
                theme: theme,
                title: title,
                subtitle: subtitle,
                leading: leading,
                trailing: trailing,
                footer: footer,
                onClose: onClose,
                showHandle: showHandle,
                showCloseButton: showCloseButton,
                bodyPadding: bodyPadding,
                bottomSafeInset: bottomInset,
                onHandleDragUpdate: onHandleDragUpdate,
                onHandleDragEnd: onHandleDragEnd,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

final class _UiBottomSheetPanel extends StatelessWidget {
  const _UiBottomSheetPanel({
    required this.theme,
    required this.child,
    required this.showHandle,
    required this.showCloseButton,
    required this.bodyPadding,
    required this.bottomSafeInset,
    this.onHandleDragUpdate,
    this.onHandleDragEnd,
    this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.footer,
    this.onClose,
  });

  final UiThemeData theme;
  final Widget child;
  final String? title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Widget? footer;
  final VoidCallback? onClose;
  final bool showHandle;
  final bool showCloseButton;
  final EdgeInsetsGeometry bodyPadding;
  final double bottomSafeInset;
  final GestureDragUpdateCallback? onHandleDragUpdate;
  final GestureDragEndCallback? onHandleDragEnd;

  @override
  Widget build(BuildContext context) {
    final closeAction = showCloseButton ? onClose : null;
    final hasHeader =
        title != null ||
        subtitle != null ||
        leading != null ||
        trailing != null ||
        closeAction != null;
    final borderRadius = BorderRadius.vertical(
      top: Radius.circular(theme.radius.xl),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colors.cream1,
        borderRadius: borderRadius,
        border: Border(top: BorderSide(color: theme.colors.cream2)),
        boxShadow: theme.elevation.shadow3,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (showHandle)
              GestureDetector(
                key: const ValueKey('ui-bottom-sheet-handle'),
                behavior: HitTestBehavior.opaque,
                onVerticalDragUpdate: onHandleDragUpdate,
                onVerticalDragEnd: onHandleDragEnd,
                child: _UiBottomSheetHandle(theme: theme),
              ),
            if (hasHeader)
              _UiBottomSheetHeader(
                theme: theme,
                title: title,
                subtitle: subtitle,
                leading: leading,
                trailing: trailing,
                onClose: closeAction,
              ),
            Flexible(
              fit: FlexFit.loose,
              child: Padding(
                padding: bodyPadding,
                child: DefaultTextStyle(
                  style: TextStyle(
                    color: theme.colors.ink1,
                    fontSize: theme.typography.body,
                    height: 1.5,
                  ),
                  child: child,
                ),
              ),
            ),
            if (footer != null)
              _UiBottomSheetFooter(theme: theme, child: footer!),
            if (bottomSafeInset > 0) SizedBox(height: bottomSafeInset),
          ],
        ),
      ),
    );
  }
}

final class _UiBottomSheetHandle extends StatelessWidget {
  const _UiBottomSheetHandle({required this.theme});

  final UiThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 6),
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colors.ink4,
            borderRadius: BorderRadius.circular(theme.radius.pill),
          ),
          child: const SizedBox(width: 36, height: 4),
        ),
      ),
    );
  }
}

final class _UiBottomSheetHeader extends StatelessWidget {
  const _UiBottomSheetHeader({
    required this.theme,
    required this.leading,
    required this.trailing,
    required this.onClose,
    this.title,
    this.subtitle,
  });

  final UiThemeData theme;
  final String? title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final closeAction = onClose;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: theme.colors.cream2)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ?leading,
            if (leading != null) const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if (title != null)
                    Text(
                      title!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: theme.colors.ink0,
                        fontFamily: isRtl
                            ? UiTypography.rtlFontFamily
                            : UiTypography.interTightFontFamily,
                        package: UiTypography.fontPackage,
                        fontSize: theme.typography.lead,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.none,
                        letterSpacing:
                            theme.typography.lead *
                            theme.typography.trackingTightEm,
                      ),
                    ),
                  if (title != null && subtitle != null)
                    const SizedBox(height: 5),
                  if (subtitle != null)
                    UiText.small(
                      subtitle!,
                      color: theme.colors.ink3,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            if (trailing != null) const SizedBox(width: 12),
            ?trailing,
            if (closeAction != null) const SizedBox(width: 12),
            if (closeAction != null)
              UiIconButton.plain(
                icon: UiIconKind.x,
                tooltip: 'Close sheet',
                onPressed: closeAction,
              ),
          ],
        ),
      ),
    );
  }
}

final class _UiBottomSheetFooter extends StatelessWidget {
  const _UiBottomSheetFooter({required this.theme, required this.child});

  final UiThemeData theme;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colors.cream0,
        border: Border(top: BorderSide(color: theme.colors.cream2)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: child,
      ),
    );
  }
}

UiThemeData _bottomSheetTheme(BuildContext context) {
  return UiTheme.maybeOf(context) ?? const UiThemeData.paper();
}
