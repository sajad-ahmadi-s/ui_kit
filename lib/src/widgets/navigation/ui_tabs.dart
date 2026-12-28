import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiTabItem {
  const UiTabItem({
    required this.value,
    required this.label,
    this.count,
    this.enabled = true,
  });

  final String value;
  final String label;
  final String? count;
  final bool enabled;
}

final class UiTabs extends StatelessWidget {
  const UiTabs({
    required this.tabs,
    required this.value,
    super.key,
    this.onChanged,
  }) : assert(tabs.length > 0, 'UiTabs requires at least one tab.');

  final List<UiTabItem> tabs;
  final String value;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final hasSelectedTab = tabs.any((tab) => tab.value == value);
    final selectedValue = hasSelectedTab ? value : tabs.first.value;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: theme.colors.cream2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          for (final tab in tabs)
            _UiTabButton(
              tab: tab,
              selected: tab.value == selectedValue,
              onChanged: onChanged,
            ),
        ],
      ),
    );
  }
}

final class _UiTabButton extends StatelessWidget {
  const _UiTabButton({
    required this.tab,
    required this.selected,
    required this.onChanged,
  });

  final UiTabItem tab;
  final bool selected;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isInteractive = tab.enabled && onChanged != null;
    final textColor = selected ? theme.colors.ink0 : theme.colors.ink3;
    final badgeBackground = selected ? theme.colors.sage3 : theme.colors.cream0;
    final badgeTextColor = selected ? theme.colors.ai3 : theme.colors.ink3;

    return Semantics(
      button: true,
      selected: selected,
      enabled: tab.enabled,
      child: FocusableActionDetector(
        enabled: isInteractive,
        mouseCursor: isInteractive
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        child: Opacity(
          opacity: tab.enabled ? 1 : 0.4,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: isInteractive && !selected
                ? () => onChanged!(tab.value)
                : null,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selected
                        ? theme.colors.sage0
                        : const Color(0x00000000),
                    width: 2,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 13,
                  horizontal: 20,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      tab.label,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (tab.count != null) const SizedBox(width: 8),
                    if (tab.count != null)
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: badgeBackground,
                          borderRadius: BorderRadius.circular(
                            theme.radius.pill,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 1,
                            horizontal: 7,
                          ),
                          child: Text(
                            tab.count!,
                            style: TextStyle(
                              color: badgeTextColor,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
