import 'package:integration_test/integration_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mp_testing/login_screen.dart';
import 'package:mp_testing/home_screen.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Full sign-in flow navigates to home', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Builder(builder: (context) {
        return LoginScreen(
          onSubmit: (email, pass) async {
            await Future.delayed(const Duration(milliseconds: 50));
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
          },
        );
      }),
    ));

    final Finder emailField = find.byKey(const Key('emailField'));
    final Finder passwordField = find.byKey(const Key('passwordField'));
    final Finder submitButton = find.byKey(const Key('submitButton'));

    await tester.enterText(emailField, 'user@example.com');
    await tester.enterText(passwordField, 'password');
    await tester.pumpAndSettle();

    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('homeText')), findsOneWidget);
  });
}
