import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/app.dart';
import 'package:vendo/core/di/injector.dart';

void main() {
  setUp(() {
    injector.clear();
    configureDependencies();
  });

  testWidgets('unauthenticated user lands on login after splash', (
    tester,
  ) async {
    await tester.pumpWidget(const VendoApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pump();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('login form shows email, password, and google button', (
    tester,
  ) async {
    await tester.pumpWidget(const VendoApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pump();

    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
  });

  testWidgets('sign up from login opens register', (tester) async {
    await tester.pumpWidget(const VendoApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pump();

    await tester.ensureVisible(find.text('Sign Up'));
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
  });

  testWidgets('forgot password from login opens reset form', (tester) async {
    await tester.pumpWidget(const VendoApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pump();

    await tester.ensureVisible(find.text('Forgot password?'));
    tester
        .widget<TextButton>(
          find.widgetWithText(TextButton, 'Forgot password?'),
        )
        .onPressed!
        .call();
    await tester.pumpAndSettle();

    expect(find.text('Reset your password'), findsOneWidget);
    expect(find.text('Send Reset Link'), findsOneWidget);
    expect(find.text('Back to Sign In'), findsOneWidget);
  });
}
