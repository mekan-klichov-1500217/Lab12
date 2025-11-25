import 'package:integration_test/integration_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/main_integration.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('sign in flow works', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    final Finder emailField = find.byKey(const Key('emailField'));
    final Finder passField = find.byKey(const Key('passwordField'));
    final Finder submitBtn = find.byKey(const Key('submitButton'));

    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passField, '123456');

    await tester.tap(submitBtn);

    await tester.pumpAndSettle();

    expect(find.byKey(const Key('homeText')), findsOneWidget);
  });
}
