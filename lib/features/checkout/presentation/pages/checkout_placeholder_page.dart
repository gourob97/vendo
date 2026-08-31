import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';

/// Phase 4 checkout stub so cart's CTA can navigate (6.7).
class CheckoutPlaceholderPage extends StatelessWidget {
  const CheckoutPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.cart);
            }
          },
        ),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.marginMobile),
          child: Text(
            'Checkout lands in Phase 4.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
