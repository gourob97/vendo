import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../cubit/home_cubit.dart';
import '../widgets/featured_products_section.dart';

/// Home tab — featured products (2.1). Categories and banners come later.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Vendo',
          style: theme.textTheme.headlineSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return state.when(
            loading: () => const SingleChildScrollView(
              padding: EdgeInsets.only(top: AppSpacing.stackMd),
              child: FeaturedProductsSkeleton(),
            ),
            loaded: (featured) => ListView(
              padding: const EdgeInsets.only(top: AppSpacing.stackMd),
              children: [FeaturedProductsSection(products: featured)],
            ),
            error: (failure) => AppErrorView(
              message: failure.message,
              onRetry: () => context.read<HomeCubit>().load(),
            ),
          );
        },
      ),
    );
  }
}
