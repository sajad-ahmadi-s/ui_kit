import 'package:flutter/widgets.dart';
import 'package:ui_kit/ui_kit.dart';

final class ReferenceSection extends StatelessWidget {
  const ReferenceSection({
    required this.number,
    required this.title,
    required this.child,
    super.key,
    this.lead,
  });

  final String number;
  final String title;
  final String? lead;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: theme.colors.cream2)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 46),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ReferenceSectionHeader(number: number, title: title, lead: lead),
            SizedBox(height: theme.spacing.sp8 - 2),
            child,
          ],
        ),
      ),
    );
  }
}

final class ReferenceSectionHeader extends StatelessWidget {
  const ReferenceSectionHeader({
    required this.number,
    required this.title,
    required this.lead,
    super.key,
  });

  final String number;
  final String title;
  final String? lead;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final titleGroup = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SizedBox(
          width: 58,
          child: Text(
            number,
            style: TextStyle(
              color: theme.colors.ai3,
              fontFamily: UiTypography.jetBrainsMonoFontFamily,
              package: UiTypography.fontPackage,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              height: 2.35,
              letterSpacing: 1.7,
            ),
          ),
        ),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: theme.colors.ink0,
              fontSize: 30,
              fontWeight: FontWeight.w600,
              height: 1.1,
              letterSpacing: 0,
            ),
          ),
        ),
      ],
    );

    if (lead == null) {
      return titleGroup;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final leadText = Text(
          lead!,
          textAlign: constraints.maxWidth >= 860
              ? TextAlign.right
              : TextAlign.left,
          style: TextStyle(
            color: theme.colors.ink2,
            fontSize: 14,
            height: 1.45,
          ),
        );

        if (constraints.maxWidth < 860) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              titleGroup,
              SizedBox(height: theme.spacing.sp3),
              leadText,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(child: titleGroup),
            SizedBox(width: theme.spacing.sp8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: leadText,
            ),
          ],
        );
      },
    );
  }
}
