import 'package:flutter/widgets.dart';
import 'package:ui_kit/ui_kit.dart';

final class ReferenceDemoTile extends StatelessWidget {
  const ReferenceDemoTile({
    required this.label,
    required this.child,
    super.key,
    this.minPreviewHeight = 64,
    this.labelStripHeight = 36,
  });

  final String label;
  final Widget child;
  final double minPreviewHeight;
  final double labelStripHeight;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final borderRadius = BorderRadius.circular(theme.radius.md);
    final borderColor = theme.colors.cream2;
    final previewBody = DecoratedBox(
      decoration: BoxDecoration(color: theme.colors.surfaceMute),
      child: Padding(
        padding: EdgeInsets.all(theme.spacing.sp4),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: minPreviewHeight),
          child: Align(alignment: Alignment.centerLeft, child: child),
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final hasBoundedHeight = constraints.hasBoundedHeight;

        return DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colors.cream1,
            border: Border.all(color: borderColor),
            borderRadius: borderRadius,
            boxShadow: theme.elevation.shadow1,
          ),
          child: Stack(
            children: <Widget>[
              ClipRRect(
                borderRadius: borderRadius,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    if (hasBoundedHeight)
                      Expanded(child: previewBody)
                    else
                      previewBody,
                    SizedBox(
                      height: labelStripHeight,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.colors.cream1,
                          border: Border(top: BorderSide(color: borderColor)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: theme.colors.ink3,
                                fontSize: 11.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(color: borderColor),
                      borderRadius: borderRadius,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
