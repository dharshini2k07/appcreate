import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stromia/main.dart';

void main() {
  testWidgets('StromiaHomePage renders all main action buttons',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: StromiaHomePage()),
    );

    expect(find.text('Stormia'), findsOneWidget);
    expect(find.text('What is a Cyclone?'), findsOneWidget);
    expect(find.text('Prepare'), findsOneWidget);
    expect(find.text('Safety Tips'), findsOneWidget);
    expect(find.text('Emergency'), findsOneWidget);
    expect(find.text('Family Contacts'), findsOneWidget);
    expect(find.text('Saved Shelters'), findsOneWidget);
    expect(find.text('Weather Info'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
