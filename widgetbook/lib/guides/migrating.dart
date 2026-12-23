import 'package:flutter/material.dart';

import '../support/code_block.dart';
import '../support/doc_page.dart';
import '../support/guide_blocks.dart';

/// How to move an app that already has its own widgets onto the package.
class MigratingSection extends StatelessWidget {
  /// Creates the section.
  const MigratingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocSection(
      title: 'Migrating an existing app',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          DocText(
            'Start with a shim: keep your design folder and turn its files '
            'into typedefs, so feature code compiles untouched. A typedef can '
            'be const-constructed, and an enum typedef resolves its values.',
          ),
          CodeBlock('''
export 'package:figuredout_ui/figuredout_ui.dart'
    show FoButton, FoButtonVariant;

@Deprecated('Use FoButton from package:figuredout_ui')
typedef AppButton = FoButton;

@Deprecated('Use FoButtonVariant from package:figuredout_ui')
typedef AppButtonVariant = FoButtonVariant;'''),
          DocText(
            '`flutter analyze` then lists every use of a deprecated name, which '
            'is your worklist for the rename. Where a signature differs, '
            'typedef is not enough: the package takes every label as a '
            'parameter and knows nothing of your routes, permissions or '
            'localizations, so keep a thin wrapper that builds those.',
          ),
          DocText(
            'Warning: `surface` is not white. White is the top of the ladder. '
            'Anything that used a white surface to mean “lifted above the '
            'page” now looks flat and must move to `surfaceRaised`: dialogs, '
            'menus, toasts, hovered rows, open tiles.',
          ),
          DocText(
            'To work on the package and the app together, add a '
            '`pubspec_overrides.yaml` beside the app’s pubspec and keep it '
            'out of version control:',
          ),
          CodeBlock('''
dependency_overrides:
  figuredout_ui:
    path: ../figuredout_ui_flutter'''),
          DocText(
            'Finish with a visual pass in light and dark at all three window '
            'classes. Behaviour and semantics tests do not notice a palette '
            'change, so they will not catch a visual regression.',
          ),
        ],
      ),
    );
  }
}
