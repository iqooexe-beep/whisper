import 'package:flutter_test/flutter_test.dart';
import 'package:whisper/app/whisper_app.dart';

void main() {
  testWidgets('WHISPER opens directly to the global feed', (tester) async {
    await tester.pumpWidget(const WhisperApp());
    await tester.pumpAndSettle();
    expect(find.text('WHISPER'), findsOneWidget);
    expect(find.text('GLOBAL CONVERSATION'), findsOneWidget);
    expect(find.text('QuietComet'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('bottom navigation opens Explore', (tester) async {
    await tester.pumpWidget(const WhisperApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Find the conversations worth your time.'), findsOneWidget);
  });
}
