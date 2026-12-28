import 'package:ui_kit/gallery.dart';
import 'package:flutter/widgets.dart';

import '../reference_primitives/reference_code_card.dart';

final class ForDevelopersSection extends StatelessWidget {
  const ForDevelopersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ReferenceSection(
      number: '07',
      title: 'For developers',
      lead: 'Use the package API from lib/ui_kit.dart. Preview widgets are available separately from package:ui_kit/gallery.dart.',
      child: ReferenceGrid(
        minItemWidth: 340,
        children: const <Widget>[
          ReferenceCodeCard(
            title: 'File structure',
            lines: <String>[
              'lib/ui_kit.dart',
              'lib/src/tokens/',
              'lib/src/theme/',
              'lib/src/widgets/actions/',
              'lib/src/widgets/avatars/',
              'lib/src/widgets/choices/',
              'lib/src/widgets/data_display/',
              'lib/src/widgets/effects/',
              'lib/src/widgets/feedback/',
              'lib/src/widgets/forms/',
              'lib/src/widgets/icons/',
              'lib/src/widgets/indicators/',
              'lib/src/widgets/navigation/',
              'lib/src/widgets/overlays/',
              'lib/src/widgets/status/',
              'lib/src/widgets/surfaces/',
              'lib/src/widgets/text/',
              '',
              'assets/fonts/',
              'assets/icons/',
              'assets/images/',
              '',
              'example/lib/src/ contains reference-page helpers only.',
            ],
          ),
          ReferenceCodeCard(
            title: 'Package usage',
            lines: <String>[
              "import 'package:ui_kit/ui_kit.dart';",
              '',
              'UiTheme(',
              '  data: const UiThemeData.paper(),',
              '  child: MaterialApp(',
              '    home: const AppHomePage(),',
              '  ),',
              ');',
              '',
              'UiAction.primary(',
              "  label: 'Continue',",
              '  onPressed: onContinue,',
              ');',
              '',
              "const UiText.h2('Project overview');",
            ],
          ),
          ReferenceCodeCard(
            title: 'Theming notes',
            lines: <String>[
              'Use UiThemeData.paper() as the production default.',
              'Additional visual modes are passive review factories.',
              'Do not import from package:ui_kit/src/...',
              'Do not copy token values into apps.',
              'Feature logic, routing, Cubits, repositories, validation, and API calls stay in consuming apps.',
              'Production widgets are exported from lib/ui_kit.dart.',
              'Internal implementation lives under lib/src/.',
              'Reference-page helpers live only in example/lib/src/.',
            ],
          ),
        ],
      ),
    );
  }
}
