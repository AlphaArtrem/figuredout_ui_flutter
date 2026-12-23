// Prose entries wrap over several lines.
// ignore_for_file: no_adjacent_strings_in_list
import 'package:flutter/material.dart';

import '../support/doc_page.dart';
import '../support/guide_blocks.dart';

/// Which component fits which job.
class ChoosingComponentGuide extends StatelessWidget {
  /// Creates the page.
  const ChoosingComponentGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return const GuidePage(
      title: 'Choosing a component',
      lede: 'Find the job on the left. Each component has a live page in the '
          'navigation.',
      children: <Widget>[
        DocSection(
          title: 'By job',
          child: DocTable(
            headings: ('If you are…', 'Use'),
            rows: <(String, String)>[
              (
                'Showing a row of related figures',
                '`FoSeamGrid` + `FoStatCardContent`'
              ),
              ('Showing one figure', '`FoStatCard`'),
              (
                'Showing records',
                '`FoDataTable` — it is a table on a wide window and cards on a narrow one'
              ),
              (
                'Showing records in a page that scrolls',
                '`FoDataTable(sizing: FoTableSizing.content, framed: false)` inside a `FoListCard` — the card grows with its rows and the page scrolls, not the table'
              ),
              (
                'Showing a grid where the cell\'s position is its meaning',
                '`FoMatrixTable` — a size breakdown, a permission grid'
              ),
              ('Showing one record\'s fields', '`FoDescriptionList`'),
              ('Framing a page region with a title', '`FoSectionSurface`'),
              (
                'Framing the whole app',
                '`FoShellScaffold` — one nav model, three layouts'
              ),
              ('Titling the app', '`FoShellAppBar`; `FoAppBar` titles a page'),
              ('Titling a page', '`FoPageHeader` — exactly one per page'),
              ('Titling a region inside a page', '`FoSectionHeader`'),
              (
                'Interrupting',
                '`FoDialog.confirm`, or `.destructive` for something irreversible'
              ),
              (
                'Collecting input',
                '`FoFormPresenter.show` — never `showDialog` or `showModalBottomSheet`'
              ),
              (
                'Collecting a yes/no',
                '`FoSwitchTile` — a boolean is a row, not a bare `Switch` beside a label'
              ),
              (
                'Collecting a calendar date',
                '`FoDateField` — typed and picked, and its text is the value'
              ),
              (
                'Two or three places to be',
                '`FoSegmentedControl` — a segment is a destination, never a filter'
              ),
              (
                'Showing a yes/no you cannot change',
                '`FoSwitchTile` with a `lock`, or `FoBooleanCell` in a table'
              ),
              ('Reporting the result of an action', '`FoToast`'),
              ('Reporting a condition that is still true', '`FoInfoBanner`'),
              ('Saying there is nothing here', '`FoEmptyState`'),
              ('Waiting for a control', '`FoSpinner`'),
              (
                'Waiting for content',
                '`FoSkeleton` — it holds the layout still'
              ),
              ('Plotting anything', 'the chart, inside a `FoChartShell`'),
              (
                'Recording work at any stage',
                '`FoStepFlow.show` with a `FoStepFlowScaffold` — three steps, dialog or full screen'
              ),
              (
                'Counting by size',
                '`FoSizeCountGrid` — Ready, Fill all ready, over-limit is a warning'
              ),
              (
                'A whole number with − and +',
                '`FoNumberField` — the value is always typeable as well'
              ),
              (
                'Picking one or several of a short list',
                '`FoChoiceGroup` — chips, grid, cards or list'
              ),
              (
                'Picking one of many records',
                '`FoLookupPicker` (or `FoEntityPickerField`) — never a long dropdown'
              ),
              (
                'A status word',
                '`FoStatusChip.entry` / `.order` / `.due` — one word and one colour per state'
              ),
              (
                'Status tabs over a list',
                '`FoStatusTabs` — counts, one row, scrolls sideways'
              ),
              (
                'Search and filters over a list',
                '`FoToolbar` — one row; `FoFilterBar(onApply:)` for an expensive report'
              ),
              (
                'A record beside its list',
                '`FoListDetailLayout` + `FoSidePanel`, the list in a `FoListCard`'
              ),
              (
                'The one main action on a phone',
                '`FoActionBar` with a large `FoButton` — below the content, never over it'
              ),
              (
                'Asking why',
                '`FoReasonDialog` / `FoReasonField` — quick reasons, required, the confirm named'
              ),
              (
                'Saying what a decision will do',
                '`FoConsequenceList`; before/after figures in `FoChangeDiff`'
              ),
              (
                'Cards side by side',
                '`FoEqualHeightRow`, or `FoResponsiveTileGrid` — equal heights'
              ),
              ('A round mark', '`FoDisc` — it never squashes into an oval'),
              ('The `?` beside a word', '`FoHint.guide` → `FoHelpGuide`'),
            ],
          ),
        ),
        DocSection(
          title: 'Pairs that look alike and are not',
          child: DocList(<String>[
            'A chip (`FoStatusChip`) carries a record’s state. A badge '
                '(`FoBadge`) counts or marks what it is attached to, and is '
                'never the only place a fact appears.',
            'A toast reports the result of an action and leaves. A banner '
                'reports a condition that is still true and stays.',
            'A switch tile (`FoSwitchTile`) collects a boolean; a boolean cell '
                '(`FoBooleanCell`) renders one in a table.',
            'A segmented control is two or three destinations; a filter bar '
                'narrows the destination you are already in.',
          ]),
        ),
      ],
    );
  }
}
