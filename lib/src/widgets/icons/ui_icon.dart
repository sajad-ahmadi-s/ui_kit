import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Icons;
import 'package:flutter_svg/flutter_svg.dart';

import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';

final class UiIcon extends StatelessWidget {
  const UiIcon({
    required this.kind,
    super.key,
    this.size = 18,
    this.stroke = 1.6,
    this.color,
  });

  final UiIconKind kind;
  final double size;
  final double stroke;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconColor =
        color ?? IconTheme.of(context).color ?? const Color(0xFF000000);

    // A running host may still have the previous package asset bundle.
    final fallback = switch (kind) {
      UiIconKind.plusCircle => Icons.add_circle_outline,
      UiIconKind.chatFilled => Icons.chat_bubble,
      UiIconKind.userFilled => Icons.person,
      UiIconKind.cogFilled => Icons.settings,
      _ => null,
    };
    return SizedBox.square(
      dimension: size,
      child: SvgPicture.asset(
        'assets/icons/${kind._assetName}.svg',
        package: 'ui_kit',
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: fallback == null
            ? null
            : (_, _, _) => Icon(fallback, size: size, color: iconColor),
        theme: SvgTheme(currentColor: iconColor),
      ),
    );
  }
}

extension on UiIconKind {
  String get _assetName {
    return switch (this) {
      UiIconKind.checkCircle => 'check-circ',
      _ => name.replaceAllMapped(
        _upperCaseLetterPattern,
        _upperCaseLetterToKebab,
      ),
    };
  }
}

final _upperCaseLetterPattern = RegExp('[A-Z]');

String _upperCaseLetterToKebab(Match match) {
  return '-${match.group(0)!.toLowerCase()}';
}
