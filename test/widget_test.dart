// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:animation_rizkyfajaranugrah/main.dart';

void main() {
  testWidgets('Animations app loads with demo items', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AnimationsApp());

    // Verify that the app title is displayed.
    expect(find.text('Flutter Animations (Chapter 9)'), findsOneWidget);

    // Verify that demo items are displayed.
    expect(find.text('Implicit Animations'), findsOneWidget);
    expect(find.text('TweenAnimationBuilder'), findsOneWidget);
    expect(find.text('Explicit Animation'), findsOneWidget);
    expect(find.text('Curves & Interval'), findsOneWidget);
    expect(find.text('Hero Animation'), findsOneWidget);
    expect(find.text('Performance Tips'), findsOneWidget);
  });
}
