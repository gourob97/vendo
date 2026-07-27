import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';

/// Phase 0 Orders tab placeholder.
class OrdersPlaceholderPage extends StatelessWidget {
  const OrdersPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.marginMobile),
          child: Text(
            'Orders land in Phase 5.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
