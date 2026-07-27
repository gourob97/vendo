import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';

/// Phase 0 Categories tab placeholder.
class CategoriesPlaceholderPage extends StatelessWidget {
  const CategoriesPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.marginMobile),
          child: Text(
            'Categories land in Phase 2.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
