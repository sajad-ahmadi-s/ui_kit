import 'package:flutter/widgets.dart';

final class UiSheetHeader extends StatelessWidget {
  const UiSheetHeader({
    super.key,
    required this.title,
    required this.leading,
    required this.trailing,
  });

  const UiSheetHeader.endAction({
    super.key,
    required this.title,
    required this.trailing,
  }) : leading = null;

  final Widget title;
  final Widget? leading;
  final Widget trailing;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 56,
    child: leading == null
        ? Row(
            children: [
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: title,
                ),
              ),
              trailing,
            ],
          )
        : Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 52),
                child: title,
              ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: leading!,
              ),
              Align(alignment: AlignmentDirectional.centerEnd, child: trailing),
            ],
          ),
  );
}
