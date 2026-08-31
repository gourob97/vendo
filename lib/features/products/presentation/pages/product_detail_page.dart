import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../../cart/domain/entities/cart.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../domain/entities/product_detail.dart';
import '../cubit/product_detail_cubit.dart';
import '../widgets/product_image_carousel.dart';
import '../widgets/product_qty_cart_bar.dart';
import '../widgets/product_variant_chips.dart';

/// Product detail (4.1–4.6). Add-to-cart goes to app-scoped [CartBloc].
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartBloc, CartState>(
      listenWhen: (previous, current) {
        final prev = previous is CartLoaded ? previous : null;
        final curr = current is CartLoaded ? current : null;
        if (curr == null) return false;
        final added =
            curr.addSuccessSignal != (prev?.addSuccessSignal ?? 0) &&
            curr.addSuccessSignal > 0;
        final failureChanged =
            curr.actionFailure != null &&
            curr.actionFailure != prev?.actionFailure;
        return added || failureChanged;
      },
      listener: (context, state) {
        if (state is! CartLoaded) return;
        final failure = state.actionFailure;
        if (failure != null) {
          AppSnackBar.error(context, message: failure.message);
          context.read<CartBloc>().add(const CartEvent.actionFailureCleared());
          return;
        }
        AppSnackBar.success(
          context,
          message: 'Added to cart',
          actionLabel: 'View Cart',
          onAction: () => context.go(AppRoutes.cart),
        );
      },
      child: BlocBuilder<ProductDetailCubit, ProductDetailState>(
        builder: (context, state) {
          final cubit = context.read<ProductDetailCubit>();
          final loaded = state is ProductDetailLoaded ? state : null;
          final title = loaded?.product.name ?? '';

          return Scaffold(
            appBar: AppBar(
              title: Text(title),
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
            body: state.when(
              loading: () => const _ProductDetailSkeleton(),
              loaded:
                  (
                    product,
                    selectedVariant,
                    selectedColor,
                    selectedSize,
                    _,
                  ) => _ProductDetailBody(
                    product: product,
                    selectedVariant: selectedVariant,
                    selectedColor: selectedColor,
                    selectedSize: selectedSize,
                  ),
              error: (failure) => AppErrorView(
                title: failure is NotFoundFailure
                    ? 'Product not found'
                    : 'Something went wrong',
                message: failure is NotFoundFailure
                    ? "We couldn't find this product."
                    : failure.message,
                onRetry: cubit.load,
              ),
            ),
            bottomNavigationBar: loaded == null
                ? null
                : ProductQtyCartBar(
                    quantity: loaded.quantity,
                    canDecrement: loaded.quantity > 1,
                    canIncrement:
                        loaded.quantity < loaded.selectedVariant.stockQty,
                    canAddToCart: loaded.selectedVariant.stockQty > 0,
                    onDecrement: cubit.decrementQuantity,
                    onIncrement: cubit.incrementQuantity,
                    onAddToCart: () => _addToCart(context, loaded),
                  ),
          );
        },
      ),
    );
  }
}

void _addToCart(BuildContext context, ProductDetailLoaded loaded) {
  if (loaded.selectedVariant.stockQty <= 0) return;
  if (loaded.quantity > loaded.selectedVariant.stockQty) return;
  final product = loaded.product;
  final variant = loaded.selectedVariant;
  context.read<CartBloc>().add(
    CartEvent.itemAdded(
      CartItem(
        id: CartItem.lineIdFor(product.id, variant.id),
        productId: product.id,
        variantId: variant.id,
        name: product.name,
        imageUrl: product.imageUrls.isEmpty ? '' : product.imageUrls.first,
        color: variant.color,
        size: variant.size,
        unitPriceCents: product.priceFor(variant),
        quantity: loaded.quantity,
      ),
    ),
  );
}

class _ProductDetailBody extends StatelessWidget {
  const _ProductDetailBody({
    required this.product,
    required this.selectedVariant,
    required this.selectedColor,
    required this.selectedSize,
  });

  final ProductDetail product;
  final ProductVariant selectedVariant;
  final String? selectedColor;
  final String? selectedSize;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductDetailCubit>();
    final priceCents = product.priceFor(selectedVariant);

    return ListView(
      children: [
        ProductImageCarousel(imageUrls: product.imageUrls),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.marginMobile),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProductInfo(
                name: product.name,
                priceCents: priceCents,
                compareAtPriceCents: product.compareAtPriceCents,
                description: product.description,
              ),
              const SizedBox(height: AppSpacing.stackLg),
              ProductVariantChips(
                product: product,
                selectedColor: selectedColor,
                selectedSize: selectedSize,
                onSelectColor: cubit.selectColor,
                onSelectSize: cubit.selectSize,
              ),
              const SizedBox(height: AppSpacing.stackMd),
              _StockIndicator(stockQty: selectedVariant.stockQty),
              const SizedBox(height: AppSpacing.stackLg),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProductInfo extends StatelessWidget {
  const _ProductInfo({
    required this.name,
    required this.priceCents,
    required this.compareAtPriceCents,
    required this.description,
  });

  final String name;
  final int priceCents;
  final int? compareAtPriceCents;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final compareAt = compareAtPriceCents;
    final showCompare = compareAt != null && compareAt > priceCents;
    final discount = showCompare
        ? (((compareAt - priceCents) / compareAt) * 100).round()
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(name, style: theme.textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.stackSm),
        Row(
          children: [
            Text(
              _formatUsdCents(priceCents),
              style: theme.textTheme.headlineSmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (showCompare) ...[
              const SizedBox(width: AppSpacing.stackSm),
              Text(
                _formatUsdCents(compareAt),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              if (discount != null && discount > 0) ...[
                const SizedBox(width: AppSpacing.stackSm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.stackSm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: colors.errorContainer,
                    borderRadius: AppRadii.borderSm,
                  ),
                  child: Text(
                    '-$discount%',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.onErrorContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ],
        ),
        if (description.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.stackMd),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }
}

class _StockIndicator extends StatelessWidget {
  const _StockIndicator({required this.stockQty});

  final int stockQty;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final Color dot;
    final String label;
    if (stockQty <= 0) {
      dot = colors.error;
      label = 'Out of Stock';
    } else if (stockQty <= AppConstants.lowStockThreshold) {
      dot = colors.tertiary;
      label = 'Only $stockQty left';
    } else {
      dot = colors.secondary;
      label = 'In Stock';
    }

    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppSpacing.stackSm),
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: dot,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _ProductDetailSkeleton extends StatelessWidget {
  const _ProductDetailSkeleton();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: AppBlockSkeleton(height: double.infinity),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.marginMobile),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppBlockSkeleton(height: 24, width: 220),
                SizedBox(height: AppSpacing.stackSm),
                AppBlockSkeleton(height: 20, width: 96),
                SizedBox(height: AppSpacing.stackMd),
                AppBlockSkeleton(height: 14),
                SizedBox(height: AppSpacing.stackSm),
                AppBlockSkeleton(height: 14),
                SizedBox(height: AppSpacing.stackSm),
                AppBlockSkeleton(height: 14, width: 180),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _formatUsdCents(int cents) {
  final sign = cents < 0 ? '-' : '';
  final abs = cents.abs();
  return '$sign\$${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
}
