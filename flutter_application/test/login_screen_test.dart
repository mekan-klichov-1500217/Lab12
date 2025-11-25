import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/login_screen.dart';

void main() {
  testWidgets('Login validation: empty fields show required errors', (tester) async {
    await tester.pumpWidget(const LoginScreen());

    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pump();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('Login validation: invalid email shows error', (tester) async {
    await tester.pumpWidget(const LoginScreen());
    await tester.enterText(find.byKey(const Key('emailField')), 'invalid-email');
    await tester.enterText(find.byKey(const Key('passwordField')), '123456');
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pump();

    expect(find.text('Invalid email format'), findsOneWidget);
  });

  testWidgets('Login validation: valid inputs trigger submit', (tester) async {
    String? capturedEmail;
    String? capturedPassword;

    await tester.pumpWidget(LoginScreen(onSubmit: (e, p) {
      capturedEmail = e;
      capturedPassword = p;
    }));

    await tester.enterText(find.byKey(const Key('emailField')), 'test@example.com');
    await tester.enterText(find.byKey(const Key('passwordField')), '123456');
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pump();

    expect(capturedEmail, 'test@example.com');
    expect(capturedPassword, '123456');
  });
}
