# Changelog

## 0.8.3

One visual fix Luxe found in its UX review. **No API changes.**

### Fixed

- **`FoNumberField` draws one box, not two.** `InputDecoration.collapsed` clears only `border`, so
  the theme's enabled, focused and disabled borders and its fill still painted a second box inside
  the count box. The outer box keeps the hairline, the focus ring and the warning and danger rings.

## 0.8.2

Two layout fixes to `FoDataTable(sizing: content)` that Luxe found moving onto it. Only `content`
changes; `fill` is untouched. **Nothing changes for an app that does not use `content`.**

### Fixed

- **A `content` row pads vertically by `spacing.xs` (4), not `sm`.** A row holding a 40 px
  control was 56 tall; it is now 48. The 48 minimum row height is unchanged.
- **A figure never touches the text after it.** In `content`, a numeric column followed by a
  text column gets an extra `spacing.sm` after the usual column gap, in the rows and the heading
  band alike.

## 0.8.1

Three fixes Luxe's browser check found in 0.8.0 and one small addition. **Nothing changes for an
app that does not opt in** to `FoCellText`; the fixes only stop the behaviour they fix.

### Fixed

- **A focused or picked row of `FoDataTable(sizing: content)` stays readable.** `InkWell` filled
  a focused row with `ThemeData.focusColor`; the row is now not filled (`focusColor`
  transparent) and a row reached by keyboard (`FocusHighlightMode.traditional`) shows a 2 px
  `focusRing` outline (new `FoTokens.rowFocusRingWidth` / `FoLayout.rowFocusRingWidth`; a click
  shows none). A picked row's hover colour is opaque
  (`Color.alphaBlend(primarySoft, surfaceRaised)`): `InkWell` paints a highlight with the alpha
  it was created with, so switching a hover colour from opaque to the translucent `primarySoft`
  painted a picked row solid primary under the pointer in the light theme.
- **The expanded `FoShellScaffold` sidebar no longer takes the page's `PrimaryScrollController`.**
  Its list had `primary: true`, so two scrollables attached to one controller on desktop and
  the page's keyboard scrolling went to the wrong one. The list now has its own
  `ScrollController`, shared with its scrollbar.
- **`ThemeData.focusColor` is a light overlay, not the ring.** It is the `focusRing` hue at the
  press step (`FoTokens.pressedOverlayOpacity`), so a Material widget's focus fill (list tile,
  menu item) no longer sits on its ink at the ring's strength. The 4dp `FoFocusRing` is unchanged.

### Added

- **`FoCellText(primary, {secondary, mono = false})`**, the one-line cell of a `content` row: the
  code or name, then muted detail after " · ". When the line does not fit, the primary text is
  drawn whole and only the secondary is ellipsised; tooltip and semantics label are the full
  text. No copy of its own.

## 0.8.0

Three fixes Luxe's web audit found and two additions it needs to put every list on one page
scroll. Additive: **nothing changes for an app that does not opt in**, except that the three
fixes below stop the behaviour they fix. Minor version because `FoDataTable` and
`FoPaginationBar` gain API. The package floor stays `flutter >=3.27.0` (the number box does not
use `TextField.selectAllOnFocus`, which arrived later).

### Fixed

- **A click in a `FoNumberField` selects its number, so typing replaces it.** A click focuses
  the box through `EditableText`'s internal-focus path, which skips select-all, and the tap has
  already put the caret where it landed, so typing "4" into a box showing 0 made "04" (and 120
  became 1420). Gaining focus now selects the whole number, by click, tap or Tab; a second click
  in a box that already has focus still places the caret. Covers `FoQuantityMatrix` and
  `FoSizeCountGrid` / `FoSizeCountRow`, which use the box. `FoMatrixNumericCell` (a stateless
  `TextFormField`) is unchanged. Reported by Luxe (W4-5).
- **A scrolled `FoFormSurface` stays where it is when something in it changes size.** The
  surface measured a scrolling body at its natural, unbounded height before laying it out in the
  room left; a scroll view laid out with nothing to scroll corrects its offset to 0, and the
  second, bounded layout restored the extent but not the offset. Anything in the body or the
  footer that changed size (a live total, a counter) therefore sent the body to the top. The
  body is now laid out in the room left first; only a body that fills a room under a third of the
  height takes the natural-height fallback. A form with live totals no longer needs
  `scrollable: false` and its own scroll view. Reported by Luxe (D-1: the first digit typed into
  the New order quantity grid).
- **`FoShellScaffold`'s sidebar and rail show there is more below.** A list taller than the
  window scrolled with its scrollbar hidden until the pointer was over it, so the last
  destinations looked absent. While the list overflows its scrollbar thumb is always visible,
  and the bottom edge fades into the sidebar's surface until the end is reached. Neither shows
  when everything fits. Reported by Luxe (F51).

### Added

- **`FoDataTable(sizing: FoTableSizing.content)`**: a table as tall as its rows, for the body of
  a `FoListCard` on a page that scrolls. `FoTableSizing { fill, content }` is new and exported;
  `fill` (the default) is the table as it was. In `content` nothing scrolls vertically (sideways
  under `minWidth`); the heading band is 36 tall in mono upper-case captions, rows are at least
  48 with a hairline above each, the whole row is the target, hover is `surfaceRaised`, the open
  row is `primarySoft` and announced selected, numeric columns right-align with a gap, the
  skeleton is a `Column`, and below the medium window class it is a column of the same cards.
  New `FoDataTable` parameters: `sizing`, `framed` (default true; false draws no surface,
  border or clip, for a body inside a card that is the frame; honoured by both sizes),
  `isSelected`, `rowKey`, `sectionOf` (a full-width heading row when the value changes, such as
  a day), the last three used by `content`. New `FoTableColumn.width`: a fixed width in logical
  pixels, honoured by both sizes.
- **`FoPaginationBar` rows per page**: optional `pageSize`, `pageSizeOptions`,
  `onPageSizeChanged`, `pageSizeLabel` (`String Function(int)`, "20 per page") and
  `pageSizeSemanticLabel`, which go together and are all worded by the caller. A compact menu
  sits left of the track; it is left out below 480 and wherever the track would be left under
  three tiles. Without them the bar is exactly what it was. Changing the size should send the
  list back to page 1; the caller does that.

### Tests

New: `test/patterns/fo_data_table_test.dart` (an unbounded parent grows and holds no vertical
`Scrollable`, row and heading sizes, upper-case captions, selection semantics, `sectionOf`,
`framed`, fixed widths, sideways scroll, sort, `rowKey`, skeleton, phone cards, `fill`
unchanged). Added to `fo_redesign_primitives_test.dart` and `fo_floor_patterns_test.dart`
(click, tap and Tab select the number, Windows and Android, and a `FoQuantityMatrix` cell), to
`fo_form_test.dart` (a scrolled body keeps its offset after one frame and after settling, with
the changing text in the body and in the footer), to `fo_patterns_test.dart` (rows per page:
picking 50, hidden under 480, no copy in the package) and to `fo_shell_test.dart` (the sidebar
cue at 1440x720). The number-field, form-surface and shell cases fail on 0.7.4; the data-table
and pagination cases use API that 0.7.4 does not have. Widgetbook: "Data table / grows with its
rows", and a rows-per-page section on the list-chrome page.

## 0.7.4

One defect the consuming app Luxe found with its production tests (P4-3 / P4b-2). No visual
change. One optional parameter is new; nothing to change in an app that takes it.

### Fixed

- **`FoShellScaffold`'s destinations are announced as buttons, and the current one as selected.**
  On the expanded sidebar a screen reader got plain text: the rows carried a tap action and a
  label but no button role and no selected state, so "Orders" was heard as text and the current
  page was not marked. On the icon-only rail the name existed only as a tooltip. Every sidebar
  row, rail item (labelled or not) and the footer is now a named button with
  `selected: true` on the current one; the rail's name is a label, with the tooltip kept as the
  pointer hint. A count badge keeps its own announcement ("3 open alerts") and a numbered
  disc's digit is no longer read into the name ("Orders", not "2 Orders"). The bottom bar
  already exposed selected tab buttons (Material's `NavigationBar`) and is unchanged.
- **The sidebar, rail and bottom bar are each one navigation container**, with their
  destinations as separate nodes inside it, instead of loose siblings of the page.
- **`FoAccountMenuButton` is named for the person.** It was announced by the single letter drawn
  on the avatar ("Y"); it is now "Yash". The tooltip is unchanged.

### Added

- **`FoShellScaffold.navigationSemanticLabel`** (`String?`, default null): the name a screen
  reader gives the navigation container ("Main navigation"). Caller-supplied, like every string
  here. Null leaves the container unnamed, which is the 0.7.3 behaviour for an app that does not
  pass it. Pass it to hear the region named.

### Tests

New: `test/patterns/fo_shell_semantics_test.dart` asserts, with `tester.getSemantics`, that each
sidebar, collapsed-rail, labelled-rail and footer destination is a named, focusable button with a
tap action and the right selected state, that the container is named with
`explicitChildNodes`, that the bottom bar's slots are selected tab buttons in a named container,
and that the account menu is named for the person. The sidebar and rail cases fail on 0.7.3.

## 0.7.3

Two defects the consuming app Luxe found on its Android test run. No API change; nothing to
change in an app that takes it.

### Fixed

- **`FoMarkedScreenshot`'s ring no longer covers the control it marks.** The ring was a border
  plus a `BoxShadow(spreadRadius: 2)` with no blur, and Flutter paints a shadow's whole shape,
  interior included, so the marked box was filled opaque (Luxe read white inside the box over a
  red picture). The ring is now painted as a band around the box (3dp primary, 2dp
  `surfaceRaised` halo outside it) and the inside is left transparent. The look outside the box
  and every parameter are unchanged. Reported by Luxe (F-4).
- **`FoSegmentedControl`'s selected segment is clearly visible in dark.** `surface` on
  `surfaceSunken` is 1.1:1 in Ink Sky and nearly the same grey in Graphite, so only the bold
  label told the choice. In dark the selected segment is now filled `surfaceRaised` with a 1dp
  `edgeStrong` hairline (a foreground decoration, taking no layout space), which is at least
  3:1 against the track in both dark palettes. Light is unchanged. Reported by Luxe (#14).

### Tests

New: a pixel test in `test/patterns/fo_floor_patterns_test.dart` (red picture: red inside the
marker box, ring and halo outside); dark selected/unselected cases in both palettes, with the 3:1
contrast of the hairline on the track, and a light-unchanged case in
`test/primitives/fo_segmented_control_test.dart`. Each fails on 0.7.2.

## 0.7.2

The nine defects a consuming app (legal_app) found with its accessibility tour, its 300% text pass
and its browser-zoom sweep, fixed here rather than patched there. Also released for the 0.6 line
as v0.6.2 (branch `release/0.6.x`), for an app that has not taken 0.7.0's palette. The tertiary
button's and primary chip's contrast was already fixed by 0.7.0's palette; only its test is new
here.

Additive except where "Changed" says; every new parameter defaults to the old behaviour or to
the fix.

### Added

- **`FoTheme.light/dark({fontFamilyFallback})`** (also `FoThemeExt.light/dark` and
  `FoTextStyles.forColors`; `dark` keeps its `palette`): the app's own script coverage, resolved
  in the app's font manifest and reaching every style the theme hands out. See README, Fonts.
  Null or empty builds the 0.7.1 styles exactly.
- **`FoButton.maxLines`** (`int?`, default null — wrap). See "Changed".
- **`FoChartShell.chartSizesItself`** (`bool`, default false): the plot height becomes a floor
  for a chart that measures itself, like `FoStageFunnel`. Closes the 0.6.1 known gap.
- **`FoCard.labelReplacesContent`** (`bool`, default false): `semanticLabel` replaces the card's
  content in the announcement, as `aria-label` does, so a labelled card is read once ("Roles",
  not "Roles, Roles"). Opt-in, because replacing drops what the content says and makes a button
  inside the card unreachable: set it only where the label is the card's complete summary and
  nothing inside is tappable. The default is the existing merge.

### Changed

- **`FoButton` wraps a label that does not fit** instead of fading it mid-word on one line. A
  label that fits is unchanged in size. `maxLines: 1` restores the faded single line for a
  fixed-height row. `FoActionButton` and `FoLoadingButton` inherit the default.
- **`FoDialog` scrolls its question and keeps its buttons on screen.** 0.7.0 scrolled the whole
  body, so where it was taller than the room the buttons were below the fold (a phone at 200%
  text, a 237-point browser-zoom window). Where everything fits nothing moves.
- **`FoDropdownField` is a `StatefulWidget`** (it owns the button's focus node). Constructors
  and fields are unchanged.

### Fixed

- **`FoDropdownField`'s tap target is the whole field, with one name.** The tappable node was
  the button's one line of text — 24dp inside a 56dp field — and had no label with nothing
  chosen. The frame is now one merged semantics node and a tap anywhere on it opens the menu.
- **`FoFormSurface` no longer overflows a sheet whose header and footer do not fit.** At 300%
  text the column overflowed by up to 287 points with the sheet's primary action off the screen.
  When the header and footer leave the body less than a third of the height, the whole surface
  scrolls as one.
- **`FoSkeletonList` fits a bounded height**, showing as many whole rows as fit, instead of
  asserting in any box shorter than four cards.
- **The Widgetbook's `Charts` page runs in the 200% pass**, with no page skipped.

### Tests

New: `test/primitives/fo_ink_contrast_test.dart` (ink and fill read off the rendered widget) and
`test/patterns/fo_dialog_test.dart`; new cases in the card, button, dropdown, form, chart,
skeleton and theme tests (including Graphite with a fallback). Every fix has a case that fails
on 0.6.1.

### For Luxe, when it repins from v0.7.1

No public API is removed or renamed. Three behaviour changes may show: a long `FoButton` label
now wraps (pass `maxLines: 1` where a row must stay one line tall); `FoDialog`'s buttons stay
put while its question scrolls; `FoSkeletonList` in a short box shows fewer rows. `FoCard` is
unchanged unless `labelReplacesContent` is set.

## 0.7.1

What the Luxe redesign boards still needed from the shell, the lookup picker and the search
palette (Main sidebar, ShellTablet, PickerWeb, PickerPhone, SearchWeb, SearchPhone), and the real
Flutter floor. Additive except where "Changed" says.

### Added

- **`FoNavItem.number` and `FoNavAction.number`** (`int?`): the leading mark is a `FoDisc` with
  the number — filled primary when the item is current, ringed otherwise — on the sidebar, the
  labelled rail and in `FoNavSheet` rows. `icon` / `selectedIcon` stay required (the bottom bar
  and the icon-only rail still use them). The digits shrink to fit at 200% text; the disc stays a
  circle of `FoTokens.iconMedium`.
- **`FoLookupPicker.show` / `FoEntityPickerField`:** `likely` options under
  `FoEntityPickerCopy.likelyLabel`, after `recent` and before the search's own answer (which no
  longer repeats what those two show); `scopes` (`FoLookupScope{label, count}`, chips in one row
  that scrolls, never wraps) with `initialScope` and `onScopeChanged` — the picker re-runs
  `search` with the same query after a switch; `noneLabel`, which resolves with the sentinel
  `FoLookupPicker.none` (`FoEntityPickerOption.isNone`; the field clears and reports null);
  `subtitle`, the caption over the title on a wide window and a line under it on a phone;
  `totalLabel(shown, total)`, the line under the list ("Showing the first 8 of 22 · keep typing");
  arrow keys and Enter on a wide window, with a footer of `FoKeyHint`s from the new
  `moveHint`, `chooseHint` and `closeHint`. `copy.scopesLabel` names the scope row.
- **`FoSearchPalette` type tabs:** `FoSearchGroup.total` and, when
  `FoSearchPaletteCopy.everythingLabel` is set and a search returns two or more groups, a
  `FoStatusTabs` row — "Everything 26 · Orders 1 · Entries 24 …" — that filters the groups in
  place. `typesLabel` names the row.

### Changed

- **`pubspec.yaml` declares `flutter: '>=3.27.0'`**, the real floor (`Color.withValues`); it
  said `>=3.19.0`, which let an older SDK resolve and then fail to compile.
- **A sidebar badge is a pill at the end of the row** (warning tone, as on the Main board's
  "Approvals 3"); the rail keeps the count on the icon. `badgeSemanticLabel` is read either way.
- **`FoLookupPicker.dialogSize` is 660 × 720** (was 560 × 600), the PickerWeb dialog, to make room
  for the scope row and the footer.
- **On a phone the picker's scan button is an icon button** named by `copy.scanLabel` — the
  labelled button beside the search box overflowed 390 points at 200% text.

## 0.7.0

The FiguredoutAI palette, and the components the Luxe Production Tracker redesign needs — built
here so every app gets them. **Breaking, visually and in a few APIs**: read "Changed — breaking"
before bumping.

### Changed — breaking

- **The palette is the web package's again.** `@figuredout/ui-web` moved from the green it was
  ported with to the FiguredoutAI palette in its `60926da` — deep teal `#15586b` on cool paper in
  light, sky `#90c2e7` on ink in dark — and this package had not followed. Every colour token in
  `FoTokens` is re-ported verbatim from `styles/tokens.css` (`569b4a2`), including the hue-matched
  shadows and the six chart hues. Nothing was green on purpose: the token file has always said
  "ported verbatim", and no consumer overrides `FoColors`. Any app that bumps will look different
  — that is the intent. `legal_app` pins `v0.6.1` and is untouched until it bumps.
  - The two contrast waivers are gone: teal on the sunken step and on its own 10% wash both clear
    4.5:1 (6.5:1). `docs/contrast-report.md` has no ⚠︎ and no ❌ rows.
  - `FoChartColors` gained a required `track` (`--chart-track`). Code that constructs a
    `FoChartColors` by hand must pass it.
- **Radii are the web package's**: buttons and fields 10 (was 8), cards 16 (was 12), plus a new
  `FoRadii.pill`. Spacing and touch targets stay Luxe's.
- **Status chips and badges are pills.** `FoStatusChip` and `FoBadge` use `FoRadii.pill`.
- **`FoDialog` is a bottom sheet on a phone** — the same words, rising from where the thumb is.
  A widget test that looked for `AlertDialog` should look for the title text; the wide form is a
  `Dialog`, not an `AlertDialog`.
- **`FoEmptyState.noResults` and `.error` use a secondary action** ("Clear filters", "Try again")
  and their own marks (neutral, danger), so couldn't-load never looks like first use.
- **`FoToast` lost its left accent rule**: the mark sits in a disc of its wash, and an optional
  `title` names the event while the message names the record.
- **`FoEntityPickerField` opens `FoLookupPicker`**, a dialog on a wide window and a full screen on
  a phone, instead of `FoFormPresenter`'s sheet. `FoEntityPickerCopy.discardCopy` is deprecated and
  ignored; `closeLabel` is new and optional (falls back to the framework's "Close").
- **Status tabs, chip rows, toolbars never wrap** (the owner's layout review): `FoStatusTabs` and
  `FoChoiceGroup`'s chips are one row that scrolls sideways; `FoScaffold`'s controls row and
  `FoFilterBar` lay search and filters out in one row through `FoToolbar` — on a phone too, where
  `FoScaffold` used to stack them.
- **`FoResponsiveTileGrid` rows are equal height** by default (`equalHeight: false` restores the
  old top-aligned rows). Tiles that contain a `LayoutBuilder` cannot be measured intrinsically —
  turn it off for those.
- **`FoNumberField.boxWidth` → `defaultBoxWidth`** (the constant); `boxWidth` is now a parameter.
- Dialogs and sheets share one scrim, the web package's: primary ink at 28%
  (`FoTokens.scrimOpacity`), set on the theme's dialog and bottom-sheet themes.

### Added — Graphite, an alternative dark palette

- **`FoTheme.dark(palette: FoDarkPalette.graphite)`** (also `FoThemeExt.dark(palette:)`,
  `FoColors.graphite`, `FoChartColors.graphite`). The default stays `FoDarkPalette.inkSky`,
  identical to `@figuredout/ui-web`'s dark, because parity is this package's rule; Graphite is
  opt-in, chosen by Luxe's owner after the floor found ink/sky hard to read. Neutral near-black
  greys, the light theme's teal lifted for a dark ground (`#3cc4c9`), true status hues, opaque
  washes, a focus ring at primary × 0.6, a needs-approval ring at warning × 0.5, chart colours
  whose sixth series is not the axis ink, and black shadows like the default dark. Values from the
  canvas `darkthemes.json`; `test/tokens/graphite_test.dart` checks every row of the contrast
  table in `notes/dark-themes.md` (7:1 body text, 3:1 input rings, ΔL* surface steps, ΔE washes),
  and `docs/contrast-report.md` now has a Graphite section. The Widgetbook has a
  "Dark · Graphite" theme, and its layout test pumps every page in it.
- **Two new colour roles on every palette:** `FoColors.swatchRing` — the ring round a garment
  colour dot, light (white × 0.35) on every dark palette so Deep Navy and Jet Black do not vanish
  — and `FoColors.warningRing`, the needs-approval button's hairline. `FoColourSwatch` and the
  warning `FoButton` use them. **Breaking for code that constructs `FoColors` by hand**: both are
  required.

### Added — primitives

- `FoIconButton` — a named 48dp glyph button on the one focus ring.
- `FoNumberField` — a controlled whole number between − and +, **always typeable**, warning and
  error rings. `FoMatrixNumericCell` and the old dropdown were uncontrolled; this is not.
- `FoProgressBar` — one value toward a total, never only as a bar (`semanticValue` is required).
- `FoProportionBar` — one whole split into outcomes (passed / alter / reject), with a legend.
- `FoSizeValueStrip` — per-size figures, read-only; wraps instead of shrinking.
- `FoChoiceGroup` — single or multiple choice as chips, a grid, cards or a list: the one control
  for every "which of these". Radio/checkbox semantics, error state, counts.
- `FoPinPad` — a PIN on a big keypad, with the wrong-PIN state.
- `FoDisclosure`, `FoAvatar`, `FoColourSwatch`, `FoKeyHint`, and `FoDisc` — a circle that stays a
  circle under any constraints; every round mark in the package is now guarded the same way.
- `FoButton`: `FoButtonVariant.warning` (needs an owner's yes), `FoButtonSize.large` (56dp phone
  action bar), `trailingIcon`. `FoActionButton` takes `size`.
- `FoStatusChip`: `icon`, and typed vocabularies `FoStatusChip.entry` (`FoEntryStatus`: Draft,
  Submitted, Change requested, Needs approval), `.order` (`FoOrderStatus`: New, Running, On hold,
  Completed, Cancelled — Running and Completed no longer share a green), `.due` (`FoDueStatus`).
  The words stay the caller's.
- `FoTextField`: `revealLabel` / `concealLabel` add a show/hide toggle to a password.
- `FoHint.guide` — the `?` that opens a guide at every width.

### Added — patterns

- Recording work: `FoStepFlow.show` + `FoStepFlowScaffold` + `FoStepper` (dialog with stepper and
  pinned footer on a wide window, full screen with segmented progress and fixed footer on a
  phone); `FoSizeCountGrid` / `FoSizeCountRow` (Ready per size, Fill all ready, over-limit warning
  not error, extra columns, live totals); `FoDoneState`.
- Lists: `FoStatusTabs`, `FoToolbar`, `FoFilterButton`, `FoFilterBar` apply mode (`onApply`,
  `pendingMessage`), `FoListDetailLayout` + `FoSidePanel` + `FoListCard` (the list fills the height
  beside the panel, pagination at the bottom), `FoActionBar` (the bottom bar that never covers the
  list).
- Feedback: `FoInfoBanner.offline`, `.locked` (Request a change), `title`, `trailing`, a `neutral`
  tone, and a titled `.error`; `FoPageState` (no access, not found); `FoOutboxItem` (offline
  entries: waiting, sent, needs you).
- Decisions: `FoReasonField` + `FoReasonDialog` (quick reasons, required reason, named confirm),
  `FoConsequenceList`, `FoChangeDiff` (before/after as a table, tiles or a list).
- Overviews: `FoStageRail` / `FoStageTile`, `FoAttentionList` / `FoAttentionItem` (with `trailing`
  and `unseen`), `FoMetricCard`, `FoChecklist`, `FoShortfallCard`, `FoCapacityGrid`,
  `FoTimeline`, `FoListGroup` / `FoListRow`, `FoEqualHeightRow`.
- Entry: `FoQuantityMatrix` (colour × size with ratio split, copy, spreadsheet paste parsing,
  pinned names, live totals, edit floors), `FoEntryListEditor` (a list typed line by line),
  `FoScanViewfinder` + `FoScanField` (the app supplies the camera), `FoAttachmentGrid`,
  `FoPrintPreview`.
- Finding: `FoLookupPicker` (search as you type, recent first, scan, stale answers dropped),
  `FoSearchPalette` (grouped global search, arrow keys and Enter), `FoDateRangePicker` (presets
  first, future days shut).
- Help: `FoHelpGuide.show` (drawer on a wide window, sheet on a phone; `eyebrow`, footer
  `actions`, `scrollTo` an anchor), `FoGuideStep`, `FoMarkedScreenshot`, `FoHelpfulVote`.
- `FoPageHeader.titleAccessory` (the `?` beside the title); `FoBarChart` `compact`, `showValues`,
  `color`, `barWidth`, `semanticLabel` (the hourly strip against a target);
  `FoShellScaffold.railLabels` (an 88dp rail with names under the icons, for tablets).

### Known gap

- `@figuredout/ui-web`'s sixth categorical hue equals its axis-label ink in both themes; the
  chart test records the collision as a known exception that fails once the web package fixes it.
- Not built, decided app-side: the tablet rail's "Stages" flyout group, the QC piece-by-piece
  reason queue (composed from `FoChoiceGroup` grid + `FoProgressBar`), session-expired re-auth
  (`FoDialog` + `FoTextField` reveal), the guide index and "On this page" rail.

## 0.6.1

Five layout fixes, all of them the same bug at twice the system text size, and a test that
would have found them. No API change; the ordinary case is pixel-identical.

**Found in a consuming app, not here.** The Widgetbook's layout test pumped every page at three
viewports in both themes and fails on overflow — and never once at a text scale, so `FoEmptyState`
and `FoInfoBanner` had been shipping overflows through four releases. That test now makes one more
pass per page at 200% text, compact and light, which is the combination that runs out of room
first. Running it for the first time found three more.

### Fixed

- **`FoInfoBanner` no longer runs its action off the right.** The message and the button were a
  `Row`, so the button kept its natural width and the message got whatever was left — until the
  button alone was wider than the banner, at which point the `Expanded` collapsed to nothing and
  the action became one nobody could reach. They are a `Wrap` now: the button drops under the
  message when the two stop fitting, at whatever text size or message length that turns out to
  be. The icon stays outside it, so it keeps its place at the top left. At ordinary size the
  layout is unchanged — two children in one run sit at either end, which is what the `Row` did.
- **`FoEmptyState` no longer paints past the bottom.** Its column is `MainAxisSize.min`, so a
  mark, a title, a hint and a button simply overflowed once they stopped fitting on a phone. It
  is a `SingleChildScrollView` over a `ConstrainedBox(minHeight: viewport)` now — centred when it
  fits, scrolling when it does not. An unbounded height returns the old widget untouched, because
  callers put this inside a `Column` and inside a `ListView` and a scroll view in either would
  assert. **This is the one worth caring about**: an empty state is what an app shows before there
  is any content to look at instead, so it is the screen somebody at 200% is most likely to be
  reading.
- **`FoSwitchTile`'s lock chip is `Flexible`.** A `Switch` is a fixed 60-odd points and never
  grows; a chip carries the caller's words at the reader's text size and does. Constrained, the
  chip's own text wraps inside it — two readable lines rather than half of one off the edge.
- **`FoChartShell`'s message slot is a floor rather than a fixed height.** Holding the plot's
  height keeps a loading, empty or failed chart from making the page jump, but the thing in that
  slot is a sentence, and a sentence at 200% is taller than a plot.
- **The type ramp use case wraps.** Two specimen columns side by side ran 310 points off a compact
  page at 200%.

### Known gap

`FoChartShell` gives its plot a fixed height because `fl_chart` fills whatever box it is in and
asserts on an unbounded one. A chart that is *not* a plot — `FoStageFunnel` — is therefore a
self-sizing widget in a fixed slot, and its labels run past the bottom at 200%. The `Charts` page
is skipped in the 200% pass, by name and with the reason in the test. The fix is an opt-out on the
shell saying "this content sizes itself", which is an API addition rather than a layout change.

## 0.6.0

One addition and one fix. The fix changes no API and no pixels, but it changes what the
component *does*, and a consuming widget test may need one line changed — see below.

### Added

- **`FoDateField`**, with `foIsoDate` and `foParseIsoDate`. A calendar date, **typed and
  picked**: a clerk entering a month of records is faster than any calendar can be tapped, and
  somebody who does this twice a month wants the calendar, so a field offering only one of the
  two is wrong for half its users and which half depends on the screen.

  Two decisions are contracts rather than defaults:

  - **The value is the controller's text, and that text is ISO-8601** — `2026-08-29`. It is the
    one written form with no ambiguity between the day and the month, which for a record
    somebody may have to defend is a safety property and not a style; it sorts as a string; and
    it is what the JSON APIs behind these apps already exchange. `foParseIsoDate` is strict
    about the round trip, because `DateTime.parse` accepts `2024-02-31` and rolls it quietly
    into March — a typo becoming a different date rather than an error.
  - **A date is not an instant.** No time and no zone. Stored as a timestamp, a hearing on the
    26th shows as the 25th to somebody whose phone is set to another country; whoever needs an
    instant derives it from this date and a zone they choose.

  `pickSemanticLabel` is required because the calendar button is icon-only and an unnamed icon
  is invisible to anyone not looking at it. `firstDate` and `lastDate` default to a century
  either side — not a guess about your domain, the absence of one. How a date is *worded* for
  reading is not this field's job: it is an input, and its text is the value.

### Fixed

- **`FoDropdownField` is controlled.** It was built on `DropdownButtonFormField`, which takes an
  `initialValue` that a `FormField` seeds **once** — `FormFieldState.didUpdateWidget` re-applies
  nothing — so the component was an uncontrolled widget wearing a controlled widget's API. Every
  change made from outside the control was dropped, silently: a form that cleared a dependent
  picker when its parent changed, or that selected a row the user had just created, went on
  showing the previous choice while the caller held the new one. Nothing threw and nothing
  logged, which is the worst shape this can have on a form about to be saved.

  The `FormField` was never earning its keep — this component has no validator — so it is gone,
  and an `InputDecorator` around a plain `DropdownButton` gives the same frame with no state to
  seed. A value with no matching item now renders as unselected instead of tripping
  `DropdownButton`'s assert, which is the state a refiltered list passes through for a frame.

  **What this may break:** a widget test that reached for `find.byType(DropdownButtonFormField)`.
  There is no `DropdownButtonFormField` in the tree any more. Target `FoDropdownField` itself —
  it wraps both the label and the menu, where Material's internals no longer do.

## 0.5.0

Additive. Nothing existing changed shape.

### Added

- **`FoSegmentedControl` and `FoSegment`** — two or three destinations, side by side, with
  exactly one current. The gap had been visible for two releases: this document has reserved
  `surfaceSunken` for "segmented-control tracks" since 0.3.0, and a consuming app's conventions
  named the component in its mapping table before it existed. The token was waiting for it.

  Three decisions worth knowing before reaching for one:

  - **A segment is a destination, not a filter.** A filter is something you set and can forget
    you set; a segment is a place you are, it is always visible, and the one you are in is
    legible without opening anything. `FoFilterBar` narrows the destination you are already in;
    this chooses between destinations.
  - **There is no unselected state and no third state.** `selectedIndex` is required, and an
    out-of-range value clamps rather than showing none as current — a control whose user cannot
    tell where they are is the one failure this component exists to prevent. Tapping the current
    segment does not fire the callback: it is where you already are, and firing would reload a
    list under somebody's thumb.
  - **Two or three, asserted.** Four is a tab bar, and four labels do not fit a phone in a
    script that runs longer than English. Labels wrap and never ellipsise for the same reason:
    a Devanagari label is longer than the English one it was sized against, and a truncated
    destination is not one anybody can read.

  `FoSegment.count` is optional and shows nothing at all when null rather than a zero — a count
  that has not loaded and a count of none are different things, and a bare zero reads as the
  second.

  The segment declares its own `onTap` in `Semantics` as well as on the `InkWell`, because
  `excludeSemantics` drops the latter. Without it a screen-reader user could read the segments
  and activate none of them; the package's own test caught that, and a review would not have.

## 0.4.0

Additive. Nothing existing changed shape.

### Added

- **`FoSwitchTile` and `FoSwitchTileLock`** — the boolean *input* the system did not have.
  `FoBooleanCell` renders a yes/no value in a table; nothing took one, so every consuming app
  composed `FoCard` with a Material `Switch` for itself. Five such call sites existed across two
  apps before this landed, none of them carrying the focus ring, and each about to invent its own
  locked state.

  Three decisions inside it are worth knowing before reaching for one:

  - **The switch does not handle input; the row does.** The `Switch` is a rendering of `value`
    inside an `IgnorePointer` and an `ExcludeFocus`, and `FoCard.onTap` owns the gesture. A live
    switch inside a tappable card fires both handlers and toggles twice — and the row is a far
    larger target than a 48dp control at the end of it for someone using one hand.
  - **A value that can never change is a word, never a greyed switch.** Pass a
    `FoSwitchTileLock` and a `FoStatusChip` carrying the caller's word replaces the switch. A
    *disabled* Material `Switch` that is **on** paints a grey track with the thumb to the right,
    which reads as **off** at a glance: a consuming app shipped five permissions labelled
    "always on" beside a control that looked off, and only a live run on a phone caught it.
  - **A null `onChanged` is the other thing** — "not now" rather than "not ever". The row dims as
    a whole and the switch keeps its on and off colours, because the misreading above comes from
    Material greying both states into one, and dimming uniformly does not.

  The row announces itself once, as a toggle: `FoCard`'s own button role is excluded, so a
  screen reader hears one control rather than a button containing a switch.

### Fixed

- **`pubspec.yaml`'s `repository:` pointed at a GitHub owner that does not exist**
  (`figuredoutai`). The repository has lived at `AlphaArtrem/figuredout_ui_flutter` since it was
  created; the field now says so. Nothing resolved it, which is exactly why it survived — a
  consumer following it got a 404 and assumed they had the wrong link.

### Internal

- `widgetbook/test/use_cases_layout_test.dart` registers pages by hand, so a use case can be
  written, generated and compiled by the web build while never being pumped at any window class.
  This change's own use case was invisible that way until the count was checked. Documented in
  `AGENTS.md`; the map is still hand-maintained.

## 0.3.0

**Ported the responsive fixes from `@figuredout/ui-web`'s `db953bf`** ("Make the system hold
together on a phone") — the one web commit since the Flutter port's baseline (`c7e0e83`).

### Changed — breaking

- **`FoPaginationBar` gained a numbered track.** It used to be just
  `totalLabel · ‹ · pageLabel · ›`; it now shows as many page numbers as its own width holds,
  anchored on first, current and last, and drops `totalLabel` / `pageLabel` below 480 logical
  pixels — the track's own highlighted tile carries the same information at that width. Fitting
  is measured on the widget, not the window, the same reason web's version measures on the
  component rather than the viewport: a bar can be handed a narrow column on a wide screen.
  Adds a required `pageSemanticLabel` — the track needs a per-tile accessible name and the
  package holds no copy.

### Changed

- **`FoStageFunnel`'s label and count now sit above a full-width bar at every width**, not only
  below a 280px threshold. Between a fixed label and a fixed count the bar was the only flexible
  thing in the row, so it was what reached zero width first as the row narrowed.
- **`FoToast`'s action is `FoButton(variant: tertiary)`, not a bare `TextButton`.** Unfilled text
  right after a message reads as padding that failed to line up with the line above it; the tint
  gives the padding somewhere to belong.
- **`FoShellAppBar` gained an optional `status` slot**, beside the title — ambient state for the
  app as a whole (a sync indicator, an environment tag), rather than another action on the right.

## 0.2.1

### Fixed — found by Luxe consuming the package

Three defects the package's own tests could not have found, because all three
need a *consumer* to place a widget the package never places itself.

- **`FoCard` now carries a `Material` inside its fill, always** — not only when
  it is tappable. Any Material child a caller puts in (a `ListTile`, a `Switch`)
  paints its ink on the nearest Material ancestor, which without this sits
  *above* the card's fill, so the ink lands behind the card. Flutter asserts
  about it rather than merely looking wrong, so a form full of list rows failed
  all at once.
- **`FoEntityPickerField`'s option rows** had the same shape of bug against
  `foOverlaySurface`.
- **`FoShellAppBar.accountMenu` is a `Widget?`, not a `FoAccountMenuButton?`.**
  The name it shows resolves when session restore completes, after the first
  frame, so an app wraps the button in its own observer and passes that — which
  the tighter type made impossible.

### Added

- **`FoSectionHeader.onTitleLongPress`** — the hint's second route. The dot is
  small and a tablet has no hover, so long-pressing the title reaches the same
  explanation. Luxe had this and it would have been lost in the port.

## 0.2.0

**The Luxe port is complete.** Every `Luxe*` component in `apps/app/lib/design/` now has a
`Fo*` counterpart, which is what phase 8 — Luxe consuming the package — was waiting on.

### Added — completing the Luxe port

- `FoDetailTable` (+ `FoDetailTableSection`, `FoDetailTableItem`, `FoDetailTableColumn`,
  `FoDetailTableRow`) — grouped fields and small tables on a detail screen. Distinct from
  `FoDescriptionList`, which is one flat list of pairs.
- `FoEntityPickerField` (+ `FoEntityPickerOption`, `FoEntityPickerCopy`) — a searchable picker
  for when a dropdown has too many options. It presents through `FoFormPresenter`, so it honours
  the dialog-versus-sheet breakpoint instead of always being a sheet.
- `showFoTextPrompt` — the one-field dialog, also through the presenter.
- `FoMotion.searchDebounce`. The `no_literals` guard caught the picker's 300ms debounce, which
  is the guard doing exactly its job: a duration in a component is a duration nobody can find.

- `FoMatrixTable` (+ `FoMatrixColumn`, `FoMatrixRow`, `FoMatrixSection`, `FoMatrixSummaryRow`)
  and its cell parts `FoMatrixHeaderText`, `FoMatrixNumericCell`, `FoMatrixTotalText`,
  `FoMatrixValidationText` — the fixed-width grid a size breakdown takes. Distinct from
  `FoDataTable`: a data table is a list of records that happens to be tabular and reflows to
  cards; a matrix is a grid where a cell's position in two dimensions is its meaning, so it
  keeps its shape and scrolls sideways.

### Fixed in the matrix port

- The frame draws its hairline in `foregroundDecoration`. Luxe's original used `Border.all`
  inside a `ClipRRect`, so the heading row and the summary row covered the frame's top and
  bottom edges — the same §3.1 bug `FoDataTable` had.
- Heading cells and the group, section and summary bands sit on `surfaceSunken` rather than on
  `surface`, matching `FoDataTable`'s heading row. In Luxe they were `surface` and `background`,
  which under the new ladder would have left a header indistinguishable from a data row (G5).
- `FoMatrixNumericCell` marks the enclosing `FoFormSurface` dirty on change, exactly as
  `FoTextField` does. Luxe's cell did not, so closing a size grid discarded the edits without
  asking — the guard every other field gets for free.
- `FoMatrixTotalText` uses `FoTextStyles.numeric` rather than the subtitle scale, so a column of
  totals aligns on its digits.

- `FoShellScaffold` (+ `FoNavGroup`, `FoNavItem`, `FoNavDestination`, `FoNavSheet`,
  `FoNavAction`) — the application shell. **One navigation model, three layouts**: a labelled
  sidebar on expanded, an icon-only rail on medium, a bottom bar on compact. An app that builds
  its phone navigation separately from its desktop navigation ends up with two that disagree
  about what exists.
- `FoShellAppBar` and `FoAccountMenuButton` (+ `FoAccountMenuItem`). Distinct from `FoAppBar`,
  which titles a *page*; this one titles the application and carries the account menu.
- `navigationBarTheme`. Material's bottom bar defaults to elevation 3 over a tinted surface,
  which was the one place in a consuming app a shadow appeared that `FoShadows` had not painted.

### Changed from the Luxe originals

- The shell holds no routes, no permissions and no l10n. Luxe's version built a thirteen-item
  registry from `PermissionKeys`, `RouteNames`, `AppLocalizations` and four feature entry
  screens, all inside the widget. The package takes the finished model and the current
  `selectedItemId`; the registry stays in Luxe, which is where that vocabulary belongs.
- Sidebar rows are one widget in two shapes rather than a `ListTile` and a hand-rolled rail
  tile. The two shared a selected state that had already drifted, and the `ListTile` version
  carried a Material paint warning Luxe had a regression test for.
- The sidebar's trailing hairline moved to `foregroundDecoration` (§3.1): a selected tile paints
  its ground to the full width of the column, so a border in the same decoration as the fill
  disappeared one row at a time.
- `FoAccountMenuButton` takes `userName` and its items instead of reading `AuthStore` and
  raising its own sign-out confirmation. Whether signing out confirms, and what it says, is a
  product decision.
- Sidebar rows and the account button compose `FoFocusRing`, so the shell has the same keyboard
  focus treatment as everything else.
- A nav sheet whose actions are all behind permissions this user lacks now says so.
  `FoNavSheet.emptyLabel` is required; Luxe hardcoded the English string.

## 0.1.0

### Added

- Tokens: `FoTokens`, `FoColors`, `FoTextStyles`, `FoShadows`, `FoMotion`, `FoLayout`
  (`FoSpacing` / `FoRadii`) and `FoChartColors`. Colours ported verbatim from
  `@figuredout/ui-web`'s `styles/tokens.css`; metrics kept from Luxe, because the consuming
  apps run on shop-floor tablets.
- Theme: `FoTheme.light()` / `.dark()`, `FoThemeExt`, `FoWindowClass` and the `context.fo*`
  extension. Every Material elevation is flattened to zero and every surface tint made
  transparent — elevation is painted by `FoShadows`, not by Material.
- Geist and Geist Mono static weights vendored into `lib/fonts/`, package-qualified so they
  resolve inside a consuming app.
- `test/tokens/contrast_test.dart`, which also generates `docs/contrast-report.md`;
  `test/tokens/no_literals_test.dart`; and `test/theme/` covering `lerp` completeness and
  the font-package argument.
- `widgetbook/` — a separate package carrying the Foundations use cases: palette with
  measured contrast, type ramp, spacing ruler, the three elevation steps, and motion.

### Added — phase 3, primitives

- `FoButton` (+ `FoButtonVariant`), `FoActionButton`, `FoLoadingButton`. Destructive carries
  `dangerFg`, not `primaryFg` and not `surface` (G4). A loading button holds its label's width
  so a row of actions does not reflow mid-submit.
- `FoFocusRing` — the one focus treatment, a 4dp ring in `focusRing`, painted through
  `foregroundDecoration`. Every interactive component composes it, so keyboard focus is one
  idea rather than one per Material widget.
- `FoCard`, deliberately **not** built on Material's `Card`: its hairline lives in
  `foregroundDecoration` so a clipped child's full-bleed band cannot cover it (rule §3.1), and
  its elevation comes from `FoShadows` rather than Material's black shadow plus surface tint.
  A tappable card lifts to `surfaceRaised` on hover.
- `FoSectionSurface`, `FoSectionHeader`, `FoStatusChip` (+ `FoStatusTone`), `FoTextField`,
  `FoDropdownField`, `FoSkeleton` / `FoSkeletonList`, `FoBooleanCell`, `FoHint`, `FoSpinner`,
  and `foOverlaySurface` — the floating surface stated once, the analogue of the web package's
  `POPOVER_SURFACE`.
- Widgetbook: 14 Primitives use cases under `02 Primitives`, and the layout test extended to
  cover them.

### Changed from the Luxe originals

- `FoStatusChip.tone` grounds its ink on the real `-soft` token, which is the pairing
  `contrast_test.dart` measures. The arbitrary-colour constructor survives for an app's own
  status vocabulary but is not covered by that test.
- `FoBooleanCell` and `FoHint` take their strings from the caller rather than reaching into an
  app's l10n or hint registry — that vocabulary is the app's.
- `FoHint` takes an `onCompactTap` callback instead of calling a toast directly; the toast
  lands in phase 4.

### Deferred to phase 4

- The dirty-form hook. Luxe's fields called `LuxeFormScope.markDirty` on every change, so
  closing a form with unsaved edits asks first. `FoFormScope` ships with the forms group;
  until then a host form must watch `onChanged` itself. Noted on both field classes.

### Added — phase 4, patterns

- Feedback: `FoToast` (+ `FoToastAction`), `FoInfoBanner` (+ `FoBannerTone`, and an `.error`
  constructor that requires a retry), `FoEmptyState` with its three constructors.
- Overlays: `FoDialog` — confirm, destructive and info — and `FoFormPresenter`, the one way to
  present a form. It owns the dialog-versus-sheet breakpoint, the root navigator, and the
  dirty-form guard, all three of which are easy to get right once and impossible to get right
  thirty times.
- Forms: `FoFormScope` / `FoFormController`, `FoFormSurface`, `FoFormActions` (+ `FoFormAction`),
  `FoFormSection` / `FoFormInlineRow` / `FoFormInlineItem`, `FoFormValidation`.
- Data: `FoDataTable` (+ `FoTableColumn`, `FoColumnSize`) — a table on a wide window, cards on a
  narrow one, from one set of columns — plus `FoPaginationBar`, `FoFilterBar`,
  `FoListSearchField` and `FoResponsiveTileGrid`.
- Layout: `FoScaffold` and `FoAppBar`.
- `data_table_2` is now a dependency. Flutter's own `DataTable` cannot size columns
  proportionally or scroll a fixed header.
- Widgetbook: 11 use cases under `03 Patterns`, covered by the layout test.

### Fixed in the port

- The dirty-form hook deferred from phase 3 is wired: `FoTextField` and `FoDropdownField` mark
  the enclosing surface dirty on change, so closing a form with unsaved edits asks first.
- `FoDataTable`'s frame draws its hairline in `foregroundDecoration`. Luxe's original used
  `Border.all` inside a `ClipRRect`, so the heading row's own background covered the frame's
  top edge — the same §3.1 bug `FoCard` exists to prevent.
- `FoToast` and `FoDialog` sit on `surfaceRaised` rather than `surface`: both cover the page, and
  under the new ladder `surface` no longer means "lifted" (G5).
- `FoToast` drops `elevation: 3` for a painted overlay shadow, per rule §3.2.

### Changed from the Luxe originals

- `FoPaginationBar` takes its counts already worded. "1–20 of 340" is a sentence, and building
  one from parts inside a design system produces a string that cannot be reordered for another
  language.
- `FoFormPresenter` takes a `FoDiscardCopy` rather than reaching into an app's l10n.
- `FoScaffold.reactiveBuilder` is a static hook an app sets once, so `primaryActionBuilder`'s
  reads stay tracked without the package depending on MobX. Luxe's guardrail — permission-gated
  actions evaluated inside an observer *by the design system* — survives the port intact.

### Added — phase 5, charts

- `FoChartShell` (+ `FoChartShellCopy`, `FoChartTableRow`) — the frame every chart goes through.
  It owns loading, empty, error, and a **view-as-table** toggle that renders the same numbers as
  text. This is the highest-value thing borrowed from the web package: without it a chart is the
  only way to read its own numbers, and a chart cannot be read by a screen reader, at 1.6x text
  scale, or by anyone who needs the exact figure rather than the shape.
- `FoChartTheme` and `FoChartLegend` — the shared `fl_chart` building blocks. Axis labels take
  chrome ink, never a series colour: a label in a series colour looks like data.
- `FoTrendChart` (+ `FoTrendSeries`), `FoBarChart` (+ `FoBarGroup`), `FoSparkline`,
  `FoParetoChart` (+ `FoParetoItem`), `FoStageFunnel` (+ `FoFunnelStage`).
- `fl_chart` and `intl` are now dependencies.
- Widgetbook: 6 use cases under `04 Charts`, covered by the layout test.

### Changed from the Luxe originals

- **G6.** Every chart passes `Duration.zero`. Luxe animated entry at 250ms unless the platform
  asked for reduced motion; the web package disables it on all four wrappers unconditionally,
  because the animation also leaves a line invisible in a background tab, in print, and to
  screenshot tooling — none of which `disableAnimations` covers.
- `FoParetoChart` normalises its cumulative line onto the bars' scale so there is one y axis.
  Dual axes let the author choose where the line crosses the bars, which means the reader
  cannot trust the crossing — and the crossing is the whole point of a pareto.
- Tooltips sit on `surfaceRaised` rather than `surface` (G5).
- `positiveMax` returning 1.0 for an empty or all-zero dataset is now covered by a test: an axis
  whose max equals its min makes `fl_chart` divide by zero, which on web is a silent NaN and a
  blank plot rather than a crash.

### Added — phase 7, the doc set

- `AGENTS.md` — the package contract, the six rules in their Flutter form, and the list of
  things that have already bitten us.
- `docs/components.md` — the surface ladder, the five rules, a choosing-a-component table, and
  the two pairs that look alike and are not (chip/badge, toast/banner).
- `docs/migrating-from-luxe.md` — the full `Luxe*` → `Fo*` symbol map, the colour-field map, and
  the seven signatures that changed because the package holds no user-facing strings.
- `components.manifest.json` — 83 symbols, machine-readable, mirroring the web manifest.
- `test/barrel_test.dart` — **G8.** The web package shipped `ChartShell` documented and
  unexported for months. This checks the manifest, the barrel and `lib/src/` all agree, in both
  directions: a symbol in the manifest that is not exported fails, and so does a file under
  `lib/src/` that nothing exports.

### Added — phase 6, the Tier A gap components

- `FoSeamGrid` / `FoSeamCell` — a set of related figures as **one object**. Four stat cards are
  four shadows the eye has to relate to each other; one seamed block is a single figure with
  four parts. It reflows 4 → 2 → 1, each step a clean divisor of the one above, because a hole
  in a grid of hairlines reads as a figure that failed to load rather than as whitespace.
- `FoStatCard` / `FoStatCardContent` (+ `FoTrend`). Rule §3.3 made concrete: the mono uppercase
  caption names the figure, the mono tabular figure is it. A trend colours the note as well as
  the arrow, so the direction does not depend on the arrow alone.
- `FoDescriptionList` (+ `FoDescriptionItem`), `FoPageHeader`, `FoBadge`, `FoThemeToggle`.
- Widgetbook: 6 use cases under `05 Dashboard`, covered by the layout test.

### Fixed

- `FoDescriptionList` sized to its parent rather than its content. Left at the default
  `MainAxisSize.max` it filled whatever height it was given, so it never visibly stacked and
  anything below it in a Column was pushed off screen. Found by the test that checks it stacks.

### Notes on the new components

- `FoBadge` and `FoStatusChip` look alike and are not: a chip carries a record's state and
  stands on its own; a badge counts the thing it is attached to and is never the only place a
  fact appears.
- `FoThemeToggle` has three states. A two-state toggle cannot express "follow the system" at
  all, so defaulting to light silently overrides the platform's preference.
- `FoPageHeader` is the only place the display scale is used. `FoSectionHeader` names a region
  inside a page; reserve the page scale or it stops meaning "this is the page".

### Known

- Light-mode `primary` (`#15803d`) is below AA on two grounds: 4.16:1 on `surfaceSunken`
  and 4.11:1 on its own 12% wash over `surface`. Both are waived and documented in
  `docs/contrast-report.md`. The colours are ported verbatim, so the fix belongs in
  `@figuredout/ui-web` first — the same way `--color-success` was darkened there.
