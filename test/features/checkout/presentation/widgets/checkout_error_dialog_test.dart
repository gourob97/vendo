import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/checkout/presentation/widgets/checkout_error_dialog.dart';
import 'package:vendo/shared/theme/app_theme.dart';

void main() {
  testWidgets('shows the failure message and returns true on Try Again', (
    tester,
  ) async {
    late bool retry;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return TextButton(
                onPressed: () async {
                  retry = await showCheckoutErrorDialog(
                    context,
                    message: 'Not enough stock',
                  );
                },
                child: const Text('Open'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't complete order"), findsOneWidget);
    expect(find.text('Not enough stock'), findsOneWidget);
    expect(find.text('Payment failed'), findsNothing);

    await tester.tap(find.text('Try Again'));
    await tester.pumpAndSettle();
    expect(retry, isTrue);
  });

  testWidgets('returns false on Back to Cart', (tester) async {
    late bool retry;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return TextButton(
                onPressed: () async {
                  retry = await showCheckoutErrorDialog(
                    context,
                    message: 'Network error',
                  );
                },
                child: const Text('Open'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Back to Cart'));
    await tester.pumpAndSettle();
    expect(retry, isFalse);
  });
}
