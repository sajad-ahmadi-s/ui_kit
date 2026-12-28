import 'package:material_ui/material_ui.dart';
import 'package:ui_kit/gallery.dart';

import 'src/sections/color_tokens_section.dart';
import 'src/sections/typography_section.dart';
import 'src/sections/space_radius_elevation_section.dart';
import 'src/sections/components_section.dart';
import 'src/sections/iconography_section.dart';
import 'src/sections/for_developers_section.dart';

void main() {
  runApp(
    const ReferenceApp(
      title: 'UI Kit Gallery',
      description: 'Explore reusable Flutter components, icons, and design tokens. Switch themes or text direction to compare layouts.',
      footer: ForDevelopersSection(),
      sections: [
        ColorTokensSection(),
        TypographySection(),
        SpaceRadiusElevationSection(),
        ComponentsSection(),
        IconographySection(),
      ],
    ),
  );
}
