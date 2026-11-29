import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:traders_and_drivers/screens/reset_password_page.dart';

void main() {
  group('ResetPasswordPage tests', () {
    testWidgets('renders password fields and reset action', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: ResetPasswordPage()));

      expect(find.text('Create New Password'), findsOneWidget);
      expect(find.text('Choose a new password'), findsOneWidget);
      expect(find.text('New Password'), findsOneWidget);
      expect(find.text('Confirm Password'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.text('Reset Password'), findsOneWidget);
    });

    testWidgets('password visibility can be toggled independently', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: ResetPasswordPage()));

      expect(find.byIcon(Icons.visibility_off), findsNWidgets(2));
      await tester.tap(find.byIcon(Icons.visibility_off).first);
      await tester.pump();

      expect(find.byIcon(Icons.visibility), findsOneWidget);
      expect(find.byIcon(Icons.visibility_off), findsOneWidget);
    });
  });
}
