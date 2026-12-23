import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:flutter/material.dart';

/// Source text on a sunken ground. Long lines wrap rather than scroll, so the
/// block fits a phone at any text size.
class CodeBlock extends StatelessWidget {
  /// Creates a code block.
  const CodeBlock(this.code, {super.key});

  /// The text, shown as written.
  final String code;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(context.foRadii.md);
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: context.foSpacing.md),
      padding: EdgeInsets.all(context.foSpacing.md),
      decoration: BoxDecoration(
        color: context.foColors.surfaceSunken,
        borderRadius: radius,
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: context.foColors.edge),
      ),
      child: Text(code, style: context.foText.numeric),
    );
  }
}
