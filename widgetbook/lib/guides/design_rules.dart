// Prose entries wrap over several lines.
// ignore_for_file: no_adjacent_strings_in_list
import 'package:flutter/material.dart';

import '../support/doc_page.dart';
import '../support/guide_blocks.dart';

/// The rules that keep screens built from the package consistent.
class DesignRulesGuide extends StatelessWidget {
  /// Creates the page.
  const DesignRulesGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return const GuidePage(
      title: 'Design rules',
      lede:
          'One UI surface for every app. When something is missing, add it to '
          'the package rather than to app code.',
      children: <Widget>[
        DocSection(
          title: 'The surface ladder',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DocText(
                'Four steps, in both themes. Which surface a thing sits on is '
                'its meaning, not a preference. Never reach for a lighter '
                'surface to create emphasis.',
              ),
              DocTable(
                headings: ('Token', 'What sits on it'),
                rows: <(String, String)>[
                  (
                    '`surfaceSunken`',
                    'Holes: text fields, segmented-control tracks, wells, table '
                        'heading rows',
                  ),
                  ('`bg`', 'The page itself'),
                  (
                    '`surface`',
                    'Anything resting on the page: cards, tables, panels',
                  ),
                  (
                    '`surfaceRaised`',
                    'Anything lifted: a dialog, a menu, a toast, a hovered row, '
                        'an open tile',
                  ),
                ],
              ),
            ],
          ),
        ),
        DocSection(
          title: 'The six rules',
          child: DocList(numbered: true, <String>[
            'A hairline is a foreground decoration, never `decoration.border`. '
                'A child that paints a full-bleed band covers a border.',
            'Three elevation steps: `FoShadows.raised` rests, `.hover` is '
                'picked up, `.overlay` covers something else. Never '
                '`Material(elevation:)` or a black shadow.',
            'Mono uppercase captions name values; mono tabular figures are '
                'values. A form label instructs, so it stays sentence-case '
                'semibold sans.',
            'One duration and one curve: `FoMotion.normal` with '
                '`FoMotion.standard`, or `FoMotion.fast` under 200ms.',
            'One focus treatment: a 4dp ring in `focusRing`, via '
                '`FoFocusRing`.',
            'No left accent borders. Tone is a soft fill, a tinted hairline and '
                'an icon, never a bar on the leading edge.',
          ]),
        ),
        DocSection(
          title: 'Layout rules',
          child: DocList(<String>[
            'Every stepper value can be typed.',
            'Tabs and chip rows never wrap; one row scrolls sideways.',
            'Search and filters share one row.',
            'A list beside a side panel fills the height, with pagination '
                'pinned to the bottom of the list card.',
            'Cards in a row are equal height.',
            'Circles stay circles, even under tight constraints.',
          ]),
        ),
        DocSection(
          title: 'Rules for consuming apps',
          child: DocList(<String>[
            'Read design values through `context.fo*`, never `FoTokens`.',
            'No hex literals, no `Colors.*` (except `transparent`), no black '
                'shadows, no `Curves.linear` or `Curves.easeInOut`, no non-zero '
                '`elevation:`.',
            'Components are presentational: props in, callbacks out, no data '
                'fetching.',
            'Every user-facing string is a parameter. The package holds no '
                'copy.',
            'Every chart goes through `FoChartShell`, so loading, empty and '
                'view-as-table behave the same and no chart is the only way to '
                'read its own numbers.',
            'Danger text on a danger fill uses `dangerFg`, never `primaryFg`.',
          ]),
        ),
      ],
    );
  }
}
