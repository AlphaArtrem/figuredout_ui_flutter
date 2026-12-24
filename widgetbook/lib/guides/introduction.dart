// Prose entries wrap over several lines.
// ignore_for_file: no_adjacent_strings_in_list
import 'package:flutter/material.dart';

import '../support/code_block.dart';
import '../support/doc_page.dart';
import '../support/guide_blocks.dart';
import 'snippets.dart';

/// What the package is and where to read next. Also the site's home page.
class IntroductionGuide extends StatelessWidget {
  /// Creates the page.
  const IntroductionGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return const GuidePage(
      title: 'FiguredOut UI',
      lede: 'The Flutter design system figuredout_ui, and the sibling of the '
          'React package @figuredout/ui-web. Compose these components instead '
          'of restyling buttons, forms, overlays, tables or headers in each app.',
      children: <Widget>[
        DocSection(
          title: 'Install',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DocText(
                'The package is installed from GitHub. Pin a tag or commit SHA '
                'for a reproducible build.',
              ),
              CodeBlock(installSnippet),
              CodeBlock(importSnippet),
            ],
          ),
        ),
        DocSection(
          title: 'Read next',
          child: DocList(<String>[
            'Getting started: the theme, reading tokens, and prompts for your '
                'coding agent.',
            'Design rules: what each surface means and the rules a component '
                'must not break.',
            'Choosing a component: which widget fits the job.',
            'Accessibility: measured contrast, text scale and semantics.',
          ]),
        ),
        DocSection(
          title: 'Using this site',
          child: DocList(<String>[
            'Every other folder in the navigation is a live component.',
            'The Theme addon switches Light, Dark and Dark · Graphite for the '
                'whole site. It starts in your system mode.',
            'The Viewport and Text scale addons check the three window classes '
                'and larger text.',
          ]),
        ),
        DocSection(
          title: 'Source',
          child: DocText(
            '`https://github.com/AlphaArtrem/figuredout_ui_flutter`',
          ),
        ),
      ],
    );
  }
}
