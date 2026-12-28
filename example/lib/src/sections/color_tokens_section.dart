import 'package:ui_kit/gallery.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';

import '../reference_primitives/reference_subsection.dart';

final class ColorTokensSection extends StatelessWidget {
  const ColorTokensSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final colors = theme.colors;

    return ReferenceSection(
      number: '01',
      title: 'Color tokens',
      lead: 'Active values mirror the selected theme mode and preserve the CSS token names from the reference.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ReferenceSubsection(
            label: 'SURFACES',
            child: ReferenceGrid(
              minItemWidth: 210,
              children: <Widget>[
                ReferenceTokenSwatch(
                  label: 'Page',
                  cssName: '--cream-0',
                  color: colors.cream0,
                ),
                ReferenceTokenSwatch(
                  label: 'Card / surface',
                  cssName: '--cream-1',
                  color: colors.cream1,
                ),
                ReferenceTokenSwatch(
                  label: 'Muted surface',
                  cssName: '--surface-mute',
                  color: colors.surfaceMute,
                ),
                ReferenceTokenSwatch(
                  label: 'Divider / border',
                  cssName: '--cream-2',
                  color: colors.cream2,
                ),
                ReferenceTokenSwatch(
                  label: 'Strong border',
                  cssName: '--cream-shadow',
                  color: colors.creamShadow,
                ),
              ],
            ),
          ),
          SizedBox(height: theme.spacing.sp8),
          ReferenceSubsection(
            label: 'INK RAMP / TEXT',
            child: ReferenceGrid(
              minItemWidth: 210,
              children: <Widget>[
                ReferenceTokenSwatch(
                  label: 'Headings',
                  cssName: '--ink-0',
                  color: colors.ink0,
                ),
                ReferenceTokenSwatch(
                  label: 'Body',
                  cssName: '--ink-1',
                  color: colors.ink1,
                ),
                ReferenceTokenSwatch(
                  label: 'Secondary',
                  cssName: '--ink-2',
                  color: colors.ink2,
                ),
                ReferenceTokenSwatch(
                  label: 'Tertiary',
                  cssName: '--ink-3',
                  color: colors.ink3,
                ),
                ReferenceTokenSwatch(
                  label: 'Faint',
                  cssName: '--ink-4',
                  color: colors.ink4,
                ),
              ],
            ),
          ),
          SizedBox(height: theme.spacing.sp8),
          ReferenceSubsection(
            label: 'SEMANTIC',
            child: ReferenceGrid(
              minItemWidth: 210,
              children: <Widget>[
                ReferenceTokenSwatch(
                  label: 'Success',
                  cssName: '--success',
                  color: colors.success,
                ),
                ReferenceTokenSwatch(
                  label: 'Success tint',
                  cssName: '--success-tint',
                  color: colors.successTint,
                ),
                ReferenceTokenSwatch(
                  label: 'In progress',
                  cssName: '--gold',
                  color: colors.gold,
                ),
                ReferenceTokenSwatch(
                  label: 'Gold tint',
                  cssName: '--gold-tint',
                  color: colors.goldTint,
                ),
                ReferenceTokenSwatch(
                  label: 'Warning / error',
                  cssName: '--terracotta',
                  color: colors.terracotta,
                ),
                ReferenceTokenSwatch(
                  label: 'Warning tint',
                  cssName: '--terracotta-tint',
                  color: colors.terracottaTint,
                ),
                ReferenceTokenSwatch(
                  label: 'Info',
                  cssName: '--info',
                  color: colors.info,
                ),
                ReferenceTokenSwatch(
                  label: 'Info tint',
                  cssName: '--info-tint',
                  color: colors.infoTint,
                ),
              ],
            ),
          ),
          SizedBox(height: theme.spacing.sp8),
          ReferenceSubsection(
            label: 'SPECTRUM — RESERVED FOR INTELLIGENCE / AI',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(theme.radius.lg),
                    gradient: LinearGradient(
                      colors: <Color>[colors.ai3, colors.ai4, colors.ai5],
                      stops: const <double>[0, 0.46, 0.86],
                    ),
                  ),
                  child: const SizedBox(height: 60),
                ),
                SizedBox(height: theme.spacing.sp4),
                ReferenceGrid(
                  minItemWidth: 210,
                  children: <Widget>[
                    ReferenceTokenSwatch(
                      label: 'Accent start',
                      cssName: '--ai-3',
                      color: colors.ai3,
                    ),
                    ReferenceTokenSwatch(
                      label: 'Accent mid',
                      cssName: '--ai-4',
                      color: colors.ai4,
                    ),
                    ReferenceTokenSwatch(
                      label: 'Accent end',
                      cssName: '--ai-5',
                      color: colors.ai5,
                    ),
                    ReferenceTokenSwatch(
                      label: 'Accent tint',
                      cssName: '--ai-tint',
                      color: colors.aiTint,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
