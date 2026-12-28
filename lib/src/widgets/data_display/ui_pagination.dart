import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';

final class UiPagination extends StatelessWidget {
  const UiPagination({
    required this.currentPage,
    required this.totalPages,
    super.key,
    this.onPageChanged,
  }) : assert(currentPage > 0),
       assert(totalPages > 0);

  final int currentPage;
  final int totalPages;
  final ValueChanged<int>? onPageChanged;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final selectedPage = currentPage.clamp(1, totalPages).toInt();
    final canGoBack = onPageChanged != null && selectedPage > 1;
    final canGoForward = onPageChanged != null && selectedPage < totalPages;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _UiPaginationIconButton(
          icon: isRtl ? UiIconKind.right : UiIconKind.left,
          semanticLabel: 'Previous page',
          onPressed: canGoBack ? () => onPageChanged!(selectedPage - 1) : null,
        ),
        SizedBox(width: theme.spacing.sp2),
        for (var page = 1; page <= totalPages; page += 1) ...<Widget>[
          _UiPaginationPageButton(
            page: page,
            selected: page == selectedPage,
            onPressed: page == selectedPage || onPageChanged == null
                ? null
                : () => onPageChanged!(page),
          ),
          if (page < totalPages) SizedBox(width: theme.spacing.sp2),
        ],
        SizedBox(width: theme.spacing.sp2),
        _UiPaginationIconButton(
          icon: isRtl ? UiIconKind.left : UiIconKind.right,
          semanticLabel: 'Next page',
          onPressed: canGoForward
              ? () => onPageChanged!(selectedPage + 1)
              : null,
        ),
      ],
    );
  }
}

final class _UiPaginationIconButton extends StatelessWidget {
  const _UiPaginationIconButton({
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  final UiIconKind icon;
  final String semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isInteractive = onPressed != null;

    return Semantics(
      button: true,
      enabled: isInteractive,
      label: semanticLabel,
      child: Opacity(
        opacity: isInteractive ? 1 : 0.4,
        child: FocusableActionDetector(
          enabled: isInteractive,
          mouseCursor: isInteractive
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onPressed,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colors.cream1,
                borderRadius: BorderRadius.circular(theme.radius.sm),
                border: Border.all(color: theme.colors.cream2),
              ),
              child: SizedBox.square(
                dimension: 34,
                child: Center(
                  child: UiIcon(
                    kind: icon,
                    size: 15,
                    stroke: 1.8,
                    color: theme.colors.ink2,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _UiPaginationPageButton extends StatelessWidget {
  const _UiPaginationPageButton({
    required this.page,
    required this.selected,
    required this.onPressed,
  });

  final int page;
  final bool selected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isInteractive = onPressed != null;
    final borderColor = selected ? theme.colors.sage0 : theme.colors.cream2;
    final backgroundColor = selected ? theme.colors.sage0 : theme.colors.cream1;
    final foregroundColor = selected
        ? const Color(0xFFFFFFFF)
        : theme.colors.ink2;

    return Semantics(
      button: true,
      enabled: selected || isInteractive,
      label: 'Page $page',
      selected: selected,
      child: FocusableActionDetector(
        enabled: isInteractive,
        mouseCursor: isInteractive
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onPressed,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(theme.radius.sm),
              border: Border.all(color: borderColor),
            ),
            child: SizedBox.square(
              dimension: 34,
              child: Center(
                child: Text(
                  '$page',
                  style: TextStyle(
                    color: foregroundColor,
                    fontFamily: UiTypography.jetBrainsMonoFontFamily,
                    package: UiTypography.fontPackage,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
