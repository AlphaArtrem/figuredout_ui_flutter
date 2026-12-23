import 'package:flutter/material.dart';

import '../support/ai_prompt.dart';
import '../support/doc_page.dart';
import '../support/guide_blocks.dart';

const String _setUp =
    'Add figuredout_ui to pubspec.yaml as a git dependency with url '
    'https://github.com/AlphaArtrem/figuredout_ui_flutter.git and ref main '
    '(pin a commit SHA if the build must be reproducible), then run flutter '
    'pub get. Set theme: FoTheme.light() and darkTheme: FoTheme.dark() on the '
    'MaterialApp. Import package:figuredout_ui/figuredout_ui.dart, render a '
    'FoButton, and confirm it uses the Geist font in both light and dark.';

const String _buildScreen =
    'Build this screen using only components from figuredout_ui. First read '
    'COMPONENT_GUIDE.md and components.manifest.json in the package root (find '
    'it in .dart_tool/package_config.json) and pick components from them '
    'rather than writing local button, form, table or overlay styling. Read '
    'colours, text styles, spacing, radii and shadows from context.foColors, '
    'foText, foSpacing, foRadii and foShadows: no hex colours, no Colors.*, no '
    'black shadows, no Material elevation. Pass every user-facing string in.';

const String _migrate =
    'Replace the hand-written UI on this screen with components from '
    'figuredout_ui. Keep behaviour and data fetching where they are: the '
    'components are presentational (props in, callbacks out). Read '
    'COMPONENT_GUIDE.md in the package root to choose the match for each '
    'element. Replace colours, borders and shadows with the context.fo* '
    'tokens, and move anything that used white to mean lifted to '
    'surfaceRaised. Run flutter analyze and flutter test, then check the '
    'screen in light and dark.';

/// Prompts for a coding agent working in a consuming app.
class AgentPromptsSection extends StatelessWidget {
  /// Creates the section.
  const AgentPromptsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocSection(
      title: 'Prompts for your coding agent',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          DocText('Copy one into your agent’s chat.'),
          AiPrompt(title: 'Set up the package', prompt: _setUp),
          AiPrompt(title: 'Build a screen', prompt: _buildScreen),
          AiPrompt(title: 'Migrate an existing screen', prompt: _migrate),
        ],
      ),
    );
  }
}
