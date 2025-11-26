import 'package:flutter_test/flutter_test.dart';
import 'package:mp_testing/counter_app.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Counter starts at 0 and increments to 1', (WidgetTester tester) async {
    await tester.pumpWidget(const CounterApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.byKey(const Key('counterText')), findsOneWidget);

    await tester.tap(find.byKey(const Key('incrementButton')));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
