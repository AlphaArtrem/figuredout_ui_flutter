# Component Guide

`figuredout_ui` provides Flutter design tokens, light and dark themes, primitives, application patterns and
charts. Compose these instead of rebuilding button, form, overlay, table or header styling in an app. The
[Widgetbook](https://alphaartrem.github.io/figuredout_ui_flutter/) shows each component live, and
[`components.manifest.json`](components.manifest.json) is the machine-readable export list.

```dart
import 'package:figuredout_ui/figuredout_ui.dart';
```

Set `theme: FoTheme.light()` and `darkTheme: FoTheme.dark()` on `MaterialApp`.

## The surface ladder

Four steps, in both themes. **Which surface a thing sits on is its meaning, not a preference.**

| Token | What sits on it |
| --- | --- |
| `surfaceSunken` | Holes: text fields, segmented-control tracks, wells, table heading rows |
| `bg` | The page itself |
| `surface` | Cards, tables, panels: anything resting on the page |
| `surfaceRaised` | Anything lifted: a dialog, a menu, a toast, a hovered row, an open tile |

White is the top of that ladder in light mode, not the resting surface. A card on `surface` separates from the
page without leaning on its hairline, which is what leaves `surfaceRaised` free to mean *lifted*.

## The six rules

1. **A hairline is a foreground decoration, never `decoration.border`.** On a container with a banded header or
   footer, a border is painted underneath the child's own background.
2. **Three elevation steps, no more.** `FoShadows.raised` rests, `.hover` is picked up, `.overlay` covers
   something else. Use `foOverlaySurface(context)` rather than restating the floating surface. No
   `Material(elevation:)`, no `Card(elevation:)`, no black shadows.
3. **Mono uppercase captions name values; mono tabular figures are values.** A form label instructs rather than
   names, so it stays sentence-case semibold sans.
4. **One duration and one curve**: `FoMotion.normal` with `FoMotion.standard`, or `FoMotion.fast` under 200ms.
5. **One focus treatment**: a 4dp ring in `focusRing`, via `FoFocusRing`.
6. **No left accent borders.** Tone is a soft fill, a tinted hairline and an icon, never a bar on the leading edge.

## Canonical list

- **Primitives**: `FoButton`, `FoActionButton`, `FoLoadingButton`, `FoIconButton`, `FoCard`, `FoTextField`,
  `FoDropdownField`, `FoDateField`, `FoNumberField`, `FoChoiceGroup`, `FoPinPad`, `FoStatusChip`,
  `FoSwitchTile`, `FoSegmentedControl`, `FoBadge`, `FoProgressBar`, `FoProportionBar`, `FoSizeValueStrip`,
  `FoDisclosure`, `FoAvatar`, `FoColourSwatch`, `FoDisc`, `FoKeyHint`, `FoSkeleton`, `FoSpinner`,
  `FoBooleanCell`, `FoHint`, `FoSectionHeader`, `FoSectionSurface`, `FoFocusRing`, `FoThemeToggle`,
  `foOverlaySurface`
- **Shell**: `FoShellScaffold`, `FoShellAppBar`, `FoAccountMenuButton`
- **Layout**: `FoScaffold`, `FoAppBar`, `FoPageHeader`, `FoResponsiveTileGrid`, `FoSeamGrid`
- **Data**: `FoDataTable`, `FoCellText`, `FoMatrixTable`, `FoPaginationBar`, `FoFilterBar`, `FoListSearchField`,
  `FoStatCard`, `FoDescriptionList`, `FoDetailTable`
- **Forms and overlays**: `FoFormPresenter`, `FoFormSurface`, `FoFormActions`, `FoFormSection`,
  `FoFormInlineRow`, `FoFormValidation`, `FoFormScope`, `FoDialog`
- **Feedback**: `FoToast`, `FoInfoBanner`, `FoEmptyState`, `FoPageState`, `FoDoneState`, `FoOutboxItem`
- **Record work**: `FoStepFlow`, `FoStepFlowScaffold`, `FoStepper`, `FoSizeCountGrid`, `FoSizeCountRow`
- **Lists**: `FoStatusTabs`, `FoToolbar`, `FoFilterButton`, `FoListDetailLayout`, `FoSidePanel`, `FoListCard`,
  `FoActionBar`
- **Finding**: `FoLookupPicker`, `FoSearchPalette`, `FoDateRangePicker`, `FoScanViewfinder`, `FoScanField`
- **Deciding**: `FoReasonField`, `FoReasonDialog`, `FoConsequenceList`, `FoChangeDiff`
- **Overviews**: `FoStageRail`, `FoStageTile`, `FoAttentionList`, `FoMetricCard`, `FoChecklist`,
  `FoShortfallCard`, `FoCapacityGrid`, `FoTimeline`, `FoListGroup`, `FoListRow`, `FoEqualHeightRow`
- **Entry**: `FoQuantityMatrix`, `FoEntryListEditor`, `FoAttachmentGrid`, `FoPrintPreview`
- **Help**: `FoHelpGuide`, `FoGuideStep`, `FoMarkedScreenshot`, `FoHelpfulVote`
- **Charts**: `FoChartShell`, `FoTrendChart`, `FoBarChart`, `FoParetoChart`, `FoStageFunnel`, `FoSparkline`,
  `FoChartTheme`, `FoChartLegend`

## Choosing a component

| If you are... | Use |
| --- | --- |
| showing a row of related figures | `FoSeamGrid` + `FoStatCardContent` |
| showing one figure | `FoStatCard` |
| showing records | `FoDataTable`: a table on a wide window and cards on a narrow one |
| showing records in a page that scrolls | `FoDataTable(sizing: FoTableSizing.content, framed: false)` inside a `FoListCard`: the card grows with its rows and the page scrolls, not the table |
| showing a grid where a cell's position is its meaning | `FoMatrixTable`: a size breakdown, a permission grid |
| showing one record's fields | `FoDescriptionList` |
| framing a page region with a title | `FoSectionSurface` |
| framing the whole app | `FoShellScaffold`: one navigation model, three layouts |
| titling the app | `FoShellAppBar`; `FoAppBar` titles a page |
| titling a page | `FoPageHeader`: exactly one per page |
| titling a region inside a page | `FoSectionHeader` |
| interrupting | `FoDialog.confirm`, or `FoDialog.destructive` for something irreversible |
| collecting input | `FoFormPresenter.show`, not `showDialog` or `showModalBottomSheet` |
| collecting a yes/no | `FoSwitchTile`: a boolean is a row, not a bare `Switch` beside a label |
| collecting a calendar date | `FoDateField`: typed *and* picked, and its text is the value |
| two or three places to be | `FoSegmentedControl`: a segment is a destination, never a filter |
| showing a yes/no you cannot change | `FoSwitchTile` with a `lock`, or `FoBooleanCell` in a table |
| reporting the result of an action | `FoToast` |
| reporting a condition that is still true | `FoInfoBanner` |
| saying there is nothing here | `FoEmptyState` |
| waiting for a control | `FoSpinner` |
| waiting for content | `FoSkeleton`: it holds the layout still |
| plotting anything | the chart, inside a `FoChartShell` |
| recording work in steps | `FoStepFlow.show` with a `FoStepFlowScaffold`: dialog or full screen |
| counting by size | `FoSizeCountGrid`: ready counts, fill all ready, over the limit is a warning |
| a whole number with - and + | `FoNumberField`: the value is always typeable as well |
| picking one or several of a short list | `FoChoiceGroup`: chips, grid, cards or list |
| picking one of many records | `FoLookupPicker` (or `FoEntityPickerField`), never a long dropdown |
| a status word | `FoStatusChip.entry` / `.order` / `.due`: one word and one colour per state |
| status tabs over a list | `FoStatusTabs`: counts, one row, scrolls sideways |
| search and filters over a list | `FoToolbar`: one row; `FoFilterBar(onApply:)` for an expensive report |
| a record beside its list | `FoListDetailLayout` + `FoSidePanel`, the list in a `FoListCard` |
| the one main action on a phone | `FoActionBar` with a large `FoButton`: below the content, never over it |
| asking why | `FoReasonDialog` / `FoReasonField`: quick reasons, required, the confirm named |
| saying what a decision will do | `FoConsequenceList`; before and after figures in `FoChangeDiff` |
| cards side by side | `FoEqualHeightRow`, or `FoResponsiveTileGrid`: equal heights |
| a round mark | `FoDisc`: it never squashes into an oval |
| the `?` beside a word | `FoHint.guide`, which opens `FoHelpGuide` |

### Look-alike pairs

- A **chip** (`FoStatusChip`) carries a record's state and stands on its own line or in its own table cell. A
  **badge** (`FoBadge`) counts or marks the thing it is attached to, and is never the only place a fact appears.
- A **toast** reports the result of an action and leaves. A **banner** reports a condition that is still true and
  stays until it is not. A banner that needs dismissing after three seconds should have been a toast.
- A **switch tile** (`FoSwitchTile`) *collects* a boolean; a **boolean cell** (`FoBooleanCell`) *renders* one in
  a table.
- A **segmented control** (`FoSegmentedControl`) is two or three *destinations*; a **filter bar**
  (`FoFilterBar`) narrows whatever destination you are already in. A filter is something you set and can forget
  you set; a segment is a place you are, with the current one always visible.

## Component rules

### FoSegmentedControl

**There is no unselected state**: `selectedIndex` is required and an out-of-range one is clamped. A screen that
has a "neither" wants a filter. **Two or three segments, asserted**: four is a tab bar, and four labels do not
fit a phone in a language that runs longer than English. The track is `surfaceSunken` and the current segment
rests on `surface` (in dark, on `surfaceRaised` with an `edgeStrong` hairline).

### FoDateField

**Its value is the controller's text, and that text is an ISO-8601 date**, such as `2026-08-29`. It has no
day-month ambiguity, sorts as a string and is what JSON APIs commonly exchange. `foIsoDate` and `foParseIsoDate`
convert, and the parse is strict about the round trip because `DateTime.parse` accepts `2024-02-31` and rolls it
into March. **A date is not an instant**: there is no time and no zone, so do not store it as a timestamp. It is
typed *and* picked because frequent entry is faster by keyboard and occasional entry by calendar.

### FoSwitchTile

**A value that can never change is a word, never a greyed switch.** Pass a `FoSwitchTileLock` and the switch is
replaced by a chip carrying your word. A null `onChanged` means "not now": it dims the row and keeps the switch's
on and off colours. A disabled Material `Switch` that is on can read as off at a glance.

## Dark palettes

`FoTheme.dark()` is the ink and sky palette shared with `@figuredout/ui-web`. For neutral greys with the light
theme's teal, opaque washes and visible hairlines and input rings, opt into Graphite with
`FoTheme.dark(palette: FoDarkPalette.graphite)`. Every component reads `context.foColors`, so nothing else
changes. `FoColourSwatch` dots are ringed with `FoColors.swatchRing`, so a swatch the colour of the ground still
has an edge.

## Layout rules

The components enforce these, so a screen gets them by composing them:

1. **Every stepper value can be typed.** `FoNumberField` always has an editable numeric box between - and +.
2. **Tabs and chip rows never wrap.** `FoStatusTabs`, `FoChoiceGroup` chips, date presets and recent searches
   are one row that scrolls sideways.
3. **Search and filters share one row.** `FoToolbar` gives the search what the filters leave, down to a minimum,
   then scrolls.
4. **A list beside a side panel fills the height.** `FoListDetailLayout` stretches both when its height is
   bounded, and `FoListCard` pins the pagination to the bottom of the list card.
5. **Cards in a row are equal height**: `FoEqualHeightRow`, `FoResponsiveTileGrid`, `FoStageRail` and
   `FoChoiceGroup`'s grid and cards stretch every item to the tallest.
6. **Circles stay circles.** `FoDisc` and the other round marks are guarded against tight constraints.

## Rules for consuming apps

- Reach design values through `context.foColors`, `.foText`, `.foSpacing`, `.foRadii`, `.foShadows` and
  `.foCharts`. Do not read `FoTokens` directly: that skips the theme, so the widget will not follow a light or
  dark switch.
- No hex literals, no `Colors.*` (except `transparent`), no black shadows, no hand-written durations, no
  `Curves.linear` or `Curves.easeInOut`, no non-zero `elevation:`.
- Keep components presentational: props in, callbacks out, no data fetching.
- Every user-facing string is a parameter. The package holds no copy, so pass labels and semantic labels already
  localised.

## Dashboard and list patterns

- `FoShellScaffold` takes **one** navigation model and renders it three ways: labelled sidebar, icon-only rail
  and bottom bar. Build the model once. Permissions and routes stay in the app: filter groups and destinations
  before passing them in, inside the app's own state observer rather than in a value captured outside it. For
  steps in an order, set `FoNavItem.number` or `FoNavAction.number`: the mark becomes a numbered `FoDisc` on the
  sidebar, the labelled rail and the nav sheet. An icon is still required for the bottom bar and the icon-only
  rail. A `badgeCount` is a warning pill on a sidebar row and a count on the rail icon. Pass
  `navigationSemanticLabel` to name the navigation container.
- `FoLookupPicker.show` (and `FoEntityPickerField`) offer a `subtitle`, `recent` then `likely` options (under
  `copy.likelyLabel`), `scopes` as `FoLookupScope` chips (switching fires `onScopeChanged` and searches again
  with the same query), `noneLabel`, which resolves with `FoLookupPicker.none` (test `option.isNone`; null still
  means closed without choosing), and `totalLabel(shown, total)`. On a wide window the arrow keys and Enter pick,
  with `FoKeyHint`s from `copy.moveHint`, `chooseHint` and `closeHint`.
- `FoSearchPalette` grows type tabs when `copy.everythingLabel` is set and a search returns two or more groups.
  Each count is the group's `FoSearchGroup.total`, or its result count.
- `FoScaffold` owns the controls row (search box, filter, primary action), so list screens keep them in one
  place.
- `FoSeamGrid` makes related figures read as one object. **Pass a child count that divides evenly by every step
  it reflows through** (4, 2, 1): a hole in a grid of hairlines reads as a figure that failed to load.
- `FoMatrixTable` is not a `FoDataTable`. A data table is a list of records, so it reflows to cards on a phone. A
  matrix keeps its shape at every width and scrolls sideways. Set `pinLeadingColumn` once the columns outrun the
  window, so row labels stay visible.
- `FoDataTable` has two sizes. `FoTableSizing.fill` (the default) needs a bounded height, scrolls its rows inside
  it and frames itself. `FoTableSizing.content` is as tall as its rows, never scrolls vertically and scrolls
  sideways under `minWidth`; the open row (`isSelected`) is filled and the whole row is the target. Use `content`
  with `framed: false` as the body of a `FoListCard` on a page that scrolls, to avoid nested scrolling.
  `FoTableColumn.width` fixes a column in both; `sectionOf` adds heading rows in `content` only.
- `FoCellText(primary, secondary:, mono:)` is the one-line cell of a `content` row: a code or name, then muted
  detail. When the line does not fit, only the secondary text is ellipsised if the primary fits. The tooltip and
  semantic label are the full text.
- `FoPaginationBar` can carry a rows-per-page menu: pass `pageSize`, `pageSizeOptions`, `onPageSizeChanged`,
  `pageSizeLabel` and `pageSizeSemanticLabel` together. It is left out on narrow bars. Send the list back to page
  1 yourself when the size changes.
- `FoDataTable` owns its loading, error and empty states. Pass `error` and `onRetry` rather than returning an
  error above the table, which would take the search box and filters with it.
- Every chart goes through `FoChartShell`, so loading, empty and view-as-table behave the same everywhere and
  **no chart is the only way to read its own numbers**.

## Things worth knowing when you use them

- **Font fallback goes through `FoTheme`, never `apply`.** Pass
  `FoTheme.light(fontFamilyFallback: [...])`. The package's styles rewrite a fallback added afterwards to this
  package's font manifest, where it does not exist.
- **Your own `TextStyle` with `fontFamily: 'Geist'` needs `package: 'figuredout_ui'`**, or it silently falls back
  to the platform font.
- **`surface` is not white.** To show something lifted above the page, use `surfaceRaised`.
- **Danger carries its own ink.** Put `dangerFg` on a `danger` fill, never `primaryFg` or `surface`.
- **Status ink goes on its soft wash** (`success` on `successSoft`, and so on). See the
  [contrast report](doc/contrast-report.md).
- **Ink needs a `Material` ancestor inside the fill.** A `ListTile` or `Switch` you put inside your own painted
  container paints its ink on the nearest `Material`; wrap it in a transparent `Material` inside the fill.
- **`FoCard.semanticLabel` is merged with the content by default**, so a label repeating the card's words is read
  twice. `labelReplacesContent` fixes that but drops everything else the content says, and makes any button inside
  unreachable to a screen reader. Set it only where the label is the complete summary.
- **Large text.** A `Row` with something flexible beside something fixed (a message beside a button, a title
  beside a chip) breaks at 200% text. Prefer a `Wrap` with `WrapAlignment.spaceBetween` given a tight width; in a
  `Column` a `Wrap` otherwise shrink-wraps and `spaceBetween` does nothing.
- **Bounded height.** `FoDataTable` in `fill` size needs a bounded height. `FoSkeletonList` shows only the rows
  that fit a bounded height. A self-sizing chart such as `FoStageFunnel` in a `FoChartShell` needs
  `chartSizesItself: true`.
