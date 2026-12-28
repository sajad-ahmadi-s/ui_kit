import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';

final class UiAvatar extends StatelessWidget {
  const UiAvatar({
    required this.name,
    super.key,
    this.color,
    this.size = 36,
    this.image,
  });

  final String name;
  final Color? color;
  final double size;
  final ImageProvider? image;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final backgroundColor = color ?? theme.colors.ink0;
    final initials = _extractInitials(name);

    if (image == null) {
      return _InitialsAvatar(
        size: size,
        initials: initials,
        backgroundColor: backgroundColor,
      );
    }

    return SizedBox.square(
      dimension: size,
      child: ClipOval(
        child: Image(
          image: image!,
          width: size,
          height: size,
          fit: BoxFit.cover,
          gaplessPlayback: true,
          errorBuilder: (context, error, stackTrace) => _InitialsAvatar(
            size: size,
            initials: initials,
            backgroundColor: backgroundColor,
          ),
        ),
      ),
    );
  }
}

final class _InitialsAvatar extends StatelessWidget {
  const _InitialsAvatar({
    required this.size,
    required this.initials,
    required this.backgroundColor,
  });

  final double size;
  final String initials;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: ClipOval(
        child: DecoratedBox(
          decoration: BoxDecoration(color: backgroundColor),
          child: Center(
            child: Text(
              initials,
              style: TextStyle(
                color: const Color(0xFFFFFFFF),
                fontFamily: UiTypography.interTightFontFamily,
                package: UiTypography.fontPackage,
                fontSize: size * 0.4,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _extractInitials(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) {
    return '?';
  }

  final parts = trimmed.split(RegExp(r'\s+'));
  final initials = StringBuffer();

  for (final part in parts) {
    if (part.isEmpty) {
      continue;
    }
    initials.write(part[0].toUpperCase());
    if (initials.length == 2) {
      break;
    }
  }

  if (initials.isEmpty) {
    return '?';
  }

  return initials.toString();
}
