import 'dart:ui' show ImageFilter;

import 'package:flutter/widgets.dart';
import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/effects/ui_pressable.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/animated/ui_animated_icons.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';

final class UiNavigationItem {
  const UiNavigationItem({
    required this.label,
    required this.icon,
    this.selectedIcon,
  });
  final String label;
  final UiIconKind icon;
  final UiIconKind? selectedIcon;
}

/// A floating, translucent navigation bar for top-level destinations.
final class UiFloatingNavigation extends StatelessWidget {
  const UiFloatingNavigation({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.docked = false,
  }) : assert(items.length > 0);

  final List<UiNavigationItem> items;
  final bool docked;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = UiTheme.of(context).colors;
    if (docked) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: colors.cream1,
          border: Border(top: BorderSide(color: colors.cream2, width: 0)),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              for (final (index, item) in items.indexed)
                Expanded(
                  child: _NavigationItem(
                    item: item,
                    selected: index == selectedIndex,
                    onPressed: () => onSelected(index),
                    activeColor: colors.primary,
                  ),
                ),
            ],
          ),
        ),
      );
    }
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.cream1.withValues(alpha: .82),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: colors.cream2),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final count = items.length;
                  final index = selectedIndex.clamp(0, count - 1);
                  return Stack(
                    children: [
                      Positioned.fill(
                        child: IgnorePointer(
                          child: AnimatedAlign(
                            duration: MediaQuery.disableAnimationsOf(context)
                                ? Duration.zero
                                : const Duration(milliseconds: 200),
                            curve: Curves.easeOutCubic,
                            alignment: AlignmentDirectional(
                              count == 1 ? 0 : 2 * index / (count - 1) - 1,
                              0,
                            ),
                            child: FractionallySizedBox(
                              widthFactor: 1 / count,
                              heightFactor: 1,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: colors.cream2,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          for (
                            var itemIndex = 0;
                            itemIndex < count;
                            itemIndex++
                          )
                            Expanded(
                              child: _NavigationItem(
                                item: items[itemIndex],
                                selected: selectedIndex == itemIndex,
                                onPressed: () => onSelected(itemIndex),
                              ),
                            ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.item,
    this.activeColor,
    required this.selected,
    required this.onPressed,
  });

  final UiNavigationItem item;
  final Color? activeColor;
  final bool selected;
  final VoidCallback onPressed;

  static Widget _transition(Widget child, Animation<double> animation) =>
      FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(
            begin: .78,
            end: 1,
          ).chain(CurveTween(curve: Curves.easeOutBack)).animate(animation),
          child: child,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final colors = UiTheme.of(context).colors;
    final color = selected ? activeColor ?? colors.ink0 : colors.ink2;
    final size = activeColor == null ? 24.0 : 26.0;
    final motion = switch ((item.icon, item.selectedIcon)) {
      (UiIconKind.user, UiIconKind.userFilled) => UiContactsIcon(
        selected: selected,
        size: size,
        color: color,
      ),
      (UiIconKind.chat, UiIconKind.chatFilled) => UiChatsIcon(
        selected: selected,
        size: size,
        color: color,
      ),
      (UiIconKind.cog, UiIconKind.cogFilled) => UiSettingsIcon(
        selected: selected,
        size: size,
        color: color,
      ),
      _ => null,
    };
    final kind = selected ? item.selectedIcon ?? item.icon : item.icon;
    final icon = UiIcon(
      key: ValueKey(kind),
      kind: kind,
      size: size,
      color: color,
    );
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: UiPressable(
        onTap: onPressed,
        excludeFromSemantics: true,
        child: ExcludeSemantics(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: activeColor == null ? 10 : 6,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (motion != null)
                  motion
                else if (item.selectedIcon == null ||
                    MediaQuery.disableAnimationsOf(context))
                  icon
                else
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    reverseDuration: const Duration(milliseconds: 130),
                    transitionBuilder: _transition,
                    child: icon,
                  ),
                SizedBox(height: activeColor == null ? 4 : 2),
                Text(
                  item.label,
                  style: TextStyle(
                    color: color,
                    fontSize: activeColor == null ? 12 : 13,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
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
