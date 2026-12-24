import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:figuredout_ui_widgetbook/support/ai_prompt.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpPrompt(
  WidgetTester tester,
  Future<Object?> Function(MethodCall call) clipboard,
) async {
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    clipboard,
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  await tester.pumpWidget(
    MaterialApp(
      theme: FoTheme.light(),
      home: const Material(
        child: AiPrompt(title: 'Set up', prompt: 'Do the thing.'),
      ),
    ),
  );
}

void main() {
  testWidgets('copies the prompt, says so, then resets', (tester) async {
    String? copied;
    await _pumpPrompt(tester, (MethodCall call) async {
      if (call.method == 'Clipboard.setData') {
        copied = (call.arguments as Map<Object?, Object?>)['text'] as String?;
      }
      return null;
    });

    await tester.tap(find.text('Copy'));
    await tester.pump();

    expect(copied, 'Do the thing.');
    expect(find.text('Copied'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Prompt copied to clipboard')),
      isSemantics(isLiveRegion: true),
    );

    await tester.pump(FoMotion.toastShort);
    expect(find.text('Copy'), findsOneWidget);
  });

  testWidgets('says when the copy is refused', (tester) async {
    await _pumpPrompt(tester, (MethodCall call) async {
      if (call.method == 'Clipboard.setData') {
        throw PlatformException(code: 'denied');
      }
      return null;
    });

    await tester.tap(find.text('Copy'));
    await tester.pump();

    expect(tester.takeException(), isA<PlatformException>());
    expect(find.textContaining('Copy failed'), findsOneWidget);
    expect(find.text('Copied'), findsNothing);
  });
}
