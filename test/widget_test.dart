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

  testWidgets('login form shows email, password, and google stub', (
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
}
