import 'dart:async';

import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'code_block.dart';

/// A prompt to paste into a coding agent: a title, the text, and a button that
/// copies it and says so.
class AiPrompt extends StatefulWidget {
  /// Creates a prompt block.
  const AiPrompt({required this.title, required this.prompt, super.key});

  /// What the prompt is for.
  final String title;

  /// The text that is copied.
  final String prompt;

  @override
  State<AiPrompt> createState() => _AiPromptState();
}

enum _CopyState { idle, copied, failed }

class _AiPromptState extends State<AiPrompt> {
  _CopyState _state = _CopyState.idle;
  Timer? _reset;

  @override
  void dispose() {
    _reset?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    _CopyState result = _CopyState.copied;
    try {
      await Clipboard.setData(ClipboardData(text: widget.prompt));
    } on Exception catch (error, stack) {
      // A browser can refuse clipboard access; the text stays selectable.
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          context: ErrorDescription('copying a prompt to the clipboard'),
        ),
      );
      result = _CopyState.failed;
    }
    if (!mounted) return;
    setState(() => _state = result);
    _reset?.cancel();
    if (result == _CopyState.copied) {
      _reset = Timer(FoMotion.toastShort, () {
        if (mounted) setState(() => _state = _CopyState.idle);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final String? status = switch (_state) {
      _CopyState.idle => null,
      _CopyState.copied => 'Prompt copied to clipboard',
      _CopyState.failed => 'Copy failed. Select the text and copy it by hand.',
    };
    return Padding(
      padding: EdgeInsets.only(bottom: context.foSpacing.lg),
      child: FoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: context.foSpacing.md,
                runSpacing: context.foSpacing.sm,
                children: <Widget>[
                  Text(
                    widget.title.toUpperCase(),
                    style: context.foText.caption,
                  ),
                  Semantics(
                    label: 'Copy prompt: ${widget.title}',
                    child: FoButton(
                      label: _state == _CopyState.copied ? 'Copied' : 'Copy',
                      variant: FoButtonVariant.secondary,
                      onPressed: _copy,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: context.foSpacing.md),
            CodeBlock(widget.prompt),
            if (status != null)
              Semantics(
                liveRegion: true,
                child: Text(status, style: context.foText.body),
              ),
          ],
        ),
      ),
    );
  }
}
