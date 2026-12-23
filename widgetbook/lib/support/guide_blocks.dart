import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:flutter/material.dart';

import 'doc_page.dart';

/// A [DocPage] whose text can be selected and copied.
class GuidePage extends StatelessWidget {
  /// Creates a guide page.
  const GuidePage({
    required this.title,
    required this.lede,
    required this.children,
    super.key,
  });

  /// See [DocPage.title].
  final String title;

  /// See [DocPage.lede].
  final String lede;

  /// See [DocPage.children].
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SelectionArea(
        child: DocPage(title: title, lede: lede, children: children),
      );
}

/// Turns `backticked` runs into mono spans.
TextSpan _inline(BuildContext context, String text) {
  final List<String> parts = text.split('`');
  return TextSpan(
    children: <TextSpan>[
      for (int i = 0; i < parts.length; i++)
        TextSpan(
          text: parts[i],
          style: i.isOdd ? context.foText.numeric : context.foText.body,
        ),
    ],
  );
}

/// A paragraph; `backticks` mark code.
class DocText extends StatelessWidget {
  /// Creates a paragraph.
  const DocText(this.text, {super.key});

  /// The paragraph.
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(bottom: context.foSpacing.md),
        child: Text.rich(_inline(context, text)),
      );
}

/// A list, numbered when [numbered]; `backticks` mark code.
class DocList extends StatelessWidget {
  /// Creates a list.
  const DocList(this.items, {this.numbered = false, super.key});

  /// One entry per line.
  final List<String> items;

  /// Whether the entries are counted, for rules that are cited by number.
  final bool numbered;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int i = 0; i < items.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: context.foSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  numbered ? '${i + 1}.' : '•',
                  style: context.foText.numeric,
                ),
                SizedBox(width: context.foSpacing.sm),
                Expanded(child: Text.rich(_inline(context, items[i]))),
              ],
            ),
          ),
      ],
    );
  }
}

/// Two columns of text with a hairline above each row.
class DocTable extends StatelessWidget {
  /// Creates a table.
  const DocTable({required this.headings, required this.rows, super.key});

  /// The two column names.
  final (String, String) headings;

  /// One pair per row; `backticks` mark code.
  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    Widget row(Widget left, Widget right) => Container(
          padding: EdgeInsets.symmetric(vertical: context.foSpacing.sm),
          foregroundDecoration: BoxDecoration(
            border: Border(top: BorderSide(color: context.foColors.edge)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(flex: 2, child: left),
              SizedBox(width: context.foSpacing.md),
              Expanded(flex: 3, child: right),
            ],
          ),
        );
    return Column(
      children: <Widget>[
        row(
          Text(headings.$1.toUpperCase(), style: context.foText.caption),
          Text(headings.$2.toUpperCase(), style: context.foText.caption),
        ),
        for (final (String left, String right) in rows)
          row(
            Text.rich(_inline(context, left)),
            Text.rich(_inline(context, right)),
          ),
      ],
    );
  }
}
