import 'package:flutter/material.dart';

import '../support/code_block.dart';
import '../support/doc_page.dart';
import '../support/guide_blocks.dart';
import 'migrating.dart';
import 'prompts.dart';
import 'snippets.dart';

/// From an empty `pubspec.yaml` to a themed screen.
class GettingStartedGuide extends StatelessWidget {
  /// Creates the page.
  const GettingStartedGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return const GuidePage(
      title: 'Getting started',
      lede: 'Install the package, give your app its theme, and read every '
          'design value from the context. Needs Flutter 3.27 and Dart 3.3 or '
          'later.',
      children: <Widget>[
        DocSection(
          title: '1. Install',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DocText(
                'Add it to `pubspec.yaml`, then run `flutter pub get`. Pin a '
                'tag or commit SHA for a reproducible build.',
              ),
              CodeBlock(installSnippet),
              CodeBlock(importSnippet),
            ],
          ),
        ),
        DocSection(
          title: '2. Theme',
          child: CodeBlock('''
MaterialApp(
  theme: FoTheme.light(),
  darkTheme: FoTheme.dark(),
  home: const HomeScreen(),
);'''),
        ),
        DocSection(
          title: '3. Read tokens from the context',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DocText(
                'Use `context.foColors`, `foText`, `foSpacing`, `foRadii`, '
                '`foShadows` and `foCharts`. Never read `FoTokens` directly: '
                'that skips the theme, so the widget will not follow a light '
                'or dark switch.',
              ),
              CodeBlock('''
Container(
  padding: EdgeInsets.all(context.foSpacing.lg),
  decoration: BoxDecoration(
    color: context.foColors.surface,
    borderRadius: BorderRadius.circular(context.foRadii.card),
    boxShadow: context.foShadows.raised,
  ),
  // A hairline goes here, never in decoration.border.
  foregroundDecoration: BoxDecoration(
    borderRadius: BorderRadius.circular(context.foRadii.card),
    border: Border.all(color: context.foColors.edge),
  ),
  child: Text('Hello', style: context.foText.body),
)'''),
            ],
          ),
        ),
        DocSection(
          title: 'Graphite, an opt-in dark palette',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DocText(
                'The default dark is ink and sky, matching the web package. '
                'Graphite uses neutral greys, the light theme’s teal, opaque '
                'washes and visible hairlines, for an app that needs a more '
                'readable dark. No screen changes.',
              ),
              CodeBlock(
                'darkTheme: FoTheme.dark(palette: FoDarkPalette.graphite),',
              ),
            ],
          ),
        ),
        DocSection(
          title: 'Other scripts',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DocText(
                'Geist covers Latin only. Bundle your own face in your app and '
                'pass it to the theme. Adding it afterwards with '
                '`textTheme.apply` does not work: the fallback is looked up '
                'in this package and silently dropped.',
              ),
              CodeBlock('''
MaterialApp(
  theme: FoTheme.light(
    fontFamilyFallback: const <String>['NotoSansDevanagari'],
  ),
  darkTheme: FoTheme.dark(
    fontFamilyFallback: const <String>['NotoSansDevanagari'],
  ),
)'''),
            ],
          ),
        ),
        DocSection(
          title: 'Actions that depend on state',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DocText(
                'The package depends on no state library. If '
                '`FoScaffold.primaryActionBuilder` reads an observable store, '
                'set this once at startup so the read is tracked. With MobX:',
              ),
              CodeBlock(
                'FoScaffold.reactiveBuilder =\n'
                '    (builder) => Observer(builder: builder);',
              ),
            ],
          ),
        ),
        MigratingSection(),
        AgentPromptsSection(),
      ],
    );
  }
}
