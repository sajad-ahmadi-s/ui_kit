import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';
import 'package:ui_kit/src/widgets/avatars/ui_avatar.dart';

final class UiAvatarPerson {
  const UiAvatarPerson({required this.name, this.color, this.image});

  final String name;
  final Color? color;
  final ImageProvider? image;
}

final class UiAvatarGroup extends StatelessWidget {
  const UiAvatarGroup({
    required this.people,
    super.key,
    this.size = 32,
    this.max = 4,
  }) : assert(max > 0, 'max must be greater than zero.');

  final List<UiAvatarPerson> people;
  final double size;
  final int max;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    if (people.isEmpty) {
      return const SizedBox.shrink();
    }

    final visibleCount = people.length < max ? people.length : max;
    final overflowCount = people.length - visibleCount;
    final visiblePeople = people.take(visibleCount).toList();
    final overlap = size * 0.3;
    final step = size - overlap;
    final itemCount = visiblePeople.length + (overflowCount > 0 ? 1 : 0);
    final width = size + ((itemCount - 1) * step);

    return SizedBox(
      width: width,
      height: size,
      child: Stack(
        children: <Widget>[
          for (var index = 0; index < visiblePeople.length; index += 1)
            Positioned(
              left: index * step,
              child: _UiAvatarGroupItem(
                size: size,
                child: UiAvatar(
                  name: visiblePeople[index].name,
                  color: visiblePeople[index].color,
                  image: visiblePeople[index].image,
                  size: size,
                ),
              ),
            ),
          if (overflowCount > 0)
            Positioned(
              left: visiblePeople.length * step,
              child: _UiAvatarGroupItem(
                size: size,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.colors.cream0,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: UiText.mono(
                      '+$overflowCount',
                      color: theme.colors.ink2,
                      maxLines: 1,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

final class _UiAvatarGroupItem extends StatelessWidget {
  const _UiAvatarGroupItem({required this.size, required this.child});

  final double size;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return SizedBox.square(
      dimension: size,
      child: Stack(
        children: <Widget>[
          Positioned.fill(child: child),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: theme.colors.cream1, width: 2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
