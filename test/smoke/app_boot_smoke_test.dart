import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity/app.dart';

void main() {
  testWidgets('boots into the serenity home screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SerenityApp()));

    expect(find.text('Serenity Home'), findsOneWidget);
    expect(find.text('Prototype starter ready.'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
