import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';

/// Product detail destination until 4.x lands.
class ProductDetailPlaceholderPage extends StatelessWidget {
  const ProductDetailPlaceholderPage({
    super.key,
    required this.productId,
    required this.productName,
  });

  final String productId;
  final String productName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: ValueKey(productId),
      appBar: AppBar(
        title: Text(productName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.home);
            }
          },
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.marginMobile),
          child: Text(
            'Product detail for $productName lands next.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
