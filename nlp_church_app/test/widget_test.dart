import 'package:flutter_test/flutter_test.dart';
import 'package:nlp_church_app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    // Verify that the app title or some home content is present.
    expect(find.text('NLP Church'), findsOneWidget);
    expect(find.text('Recommended for You'), findsOneWidget);
  });
}
