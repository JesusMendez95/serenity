import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity/app.dart';

void main() {
  testWidgets('navigates from home to prototype and back', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SerenityApp()));

    expect(find.text('Open Prototype'), findsOneWidget);

    await tester.tap(find.text('Open Prototype'));
    await tester.pumpAndSettle();

    expect(find.text('Prototype Screen'), findsOneWidget);
    expect(find.text('Back Home'), findsOneWidget);

    await tester.tap(find.text('Back Home'));
    await tester.pumpAndSettle();

    expect(find.text('Serenity Home'), findsOneWidget);
  });
}
