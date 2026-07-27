import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';

/// Phase 0 Cart tab placeholder.
class CartPlaceholderPage extends StatelessWidget {
  const CartPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.marginMobile),
          child: Text(
            'Cart lands in Phase 3.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
