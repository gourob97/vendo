import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/app.dart';

void main() {
  testWidgets('Main shell shows bottom navigation tabs', (tester) async {
    await tester.pumpWidget(const VendoApp());
    // Shimmer on Home never "settles" — use finite pumps.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Phase 0 scaffold'), findsOneWidget);
  });

  testWidgets('Theme toggle switches brightness from Profile', (tester) async {
    await tester.pumpWidget(const VendoApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.text('Profile'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      Theme.of(tester.element(find.byType(Scaffold).first)).brightness,
      Brightness.light,
    );

    await tester.tap(find.text('Switch to dark'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      Theme.of(tester.element(find.byType(Scaffold).first)).brightness,
      Brightness.dark,
    );
  });
}
