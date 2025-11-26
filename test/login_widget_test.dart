import 'package:flutter_test/flutter_test.dart';
import 'package:mp_testing/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Login validation - required fields and email format and enable submit', (WidgetTester tester) async {
    await tester.pumpWidget(const LoginScreen());

    final Finder emailField = find.byKey(const Key('emailField'));
    final Finder passwordField = find.byKey(const Key('passwordField'));
    final Finder submitButton = find.byKey(const Key('submitButton'));
    ElevatedButton buttonWidget = tester.widget<ElevatedButton>(submitButton);
    expect(buttonWidget.onPressed, isNull);

    await tester.tap(submitButton);
    await tester.pump();

    await tester.enterText(emailField, 'invalid-email');
    await tester.enterText(passwordField, '1234');
    await tester.pump();

    buttonWidget = tester.widget<ElevatedButton>(submitButton);
    expect(buttonWidget.onPressed, isNull);

    await tester.enterText(emailField, 'user@example.com');
    await tester.pump();

    final ElevatedButton btnAfter = tester.widget<ElevatedButton>(submitButton);
    expect(btnAfter.onPressed, isNotNull);
  });
}
