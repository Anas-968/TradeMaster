import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:traders_and_drivers/screens/forgot_password_page.dart';

void main() {
  group('ForgotPasswordPage tests', () {
    testWidgets('renders phone number form and OTP action', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: ForgotPasswordPage()));

      expect(find.text('Forgot Password'), findsOneWidget);
      expect(find.text('Reset your password'), findsOneWidget);
      expect(find.text('Phone Number'), findsOneWidget);
      expect(find.byType(TextFormField), findsOneWidget);
      expect(find.text('Send OTP'), findsOneWidget);
    });

    testWidgets('phone number field accepts input', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: ForgotPasswordPage()));

      await tester.enterText(find.byType(TextFormField), '91234567');
      await tester.pump();

      expect(find.text('91234567'), findsOneWidget);
    });
  });
}
