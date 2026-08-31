import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/shared/theme/app_theme.dart';

void main() {
  testWidgets('dark theme title styles use onSurface, not black', (
    tester,
  ) async {
    late TextTheme textTheme;
    late Color onSurface;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: Builder(
          builder: (context) {
            final theme = Theme.of(context);
            textTheme = theme.textTheme;
            onSurface = theme.colorScheme.onSurface;
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(textTheme.titleMedium?.color, onSurface);
    expect(textTheme.titleSmall?.color, onSurface);
    expect(textTheme.titleMedium?.color, isNot(Colors.black));
  });
}
