import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product_detail.dart';
import '../../domain/repositories/product_repository.dart';

part 'product_detail_cubit.freezed.dart';
part 'product_detail_state.dart';

/// Route-scoped product detail (4.1–4.6). Add-to-cart is UI-only until Phase 3.
class ProductDetailCubit extends Cubit<ProductDetailState> {
  ProductDetailCubit({required this.productRepository, required this.productId})
    : super(const ProductDetailState.loading());

  final ProductRepository productRepository;
  final String productId;

  Future<void> load() async {
    if (state is! ProductDetailLoading) {
      emit(const ProductDetailState.loading());
    }
    final result = await productRepository.getById(productId);
    if (isClosed) return;
    result.when(
      success: (product) {
        final variant = _initialVariant(product.variants);
        emit(
          ProductDetailState.loaded(
            product: product,
            selectedVariant: variant,
            selectedColor: variant.color,
            selectedSize: variant.size,
            quantity: _clampQuantity(1, variant.stockQty),
          ),
        );
      },
      failure: (failure) => emit(ProductDetailState.error(failure)),
    );
  }

  void selectColor(String color) {
    final current = state;
    if (current is! ProductDetailLoaded) return;
    final next = _variantForColor(
      current.product.variants,
      color,
      current.selectedSize,
    );
    if (next == null) return;
    emit(
      current.copyWith(
        selectedVariant: next,
        selectedColor: next.color,
        selectedSize: next.size,
        quantity: _clampQuantity(current.quantity, next.stockQty),
      ),
    );
  }

  void selectSize(String size) {
    final current = state;
    if (current is! ProductDetailLoaded) return;
    final next = _variantForSize(
      current.product.variants,
      size,
      current.selectedColor,
    );
    if (next == null) return;
    emit(
      current.copyWith(
        selectedVariant: next,
        selectedColor: next.color,
        selectedSize: next.size,
        quantity: _clampQuantity(current.quantity, next.stockQty),
      ),
    );
  }

  void incrementQuantity() {
    final current = state;
    if (current is! ProductDetailLoaded) return;
    final next = current.quantity + 1;
    if (next > current.selectedVariant.stockQty) return;
    emit(current.copyWith(quantity: next));
  }

  void decrementQuantity() {
    final current = state;
    if (current is! ProductDetailLoaded) return;
    if (current.quantity <= 1) return;
    emit(current.copyWith(quantity: current.quantity - 1));
  }

  void addToCart() {
    final current = state;
    if (current is! ProductDetailLoaded) return;
    if (current.selectedVariant.stockQty <= 0) return;
    if (current.quantity > current.selectedVariant.stockQty) return;
    emit(current.copyWith(addToCartSignal: current.addToCartSignal + 1));
  }

  static ProductVariant _initialVariant(List<ProductVariant> variants) {
    for (final variant in variants) {
      if (variant.stockQty > 0) return variant;
    }
    return variants.first;
  }

  static ProductVariant? _variantForColor(
    List<ProductVariant> variants,
    String color,
    String? currentSize,
  ) {
    final sameColor = variants.where((v) => v.color == color).toList();
    if (sameColor.isEmpty) return null;
    final keepSize = sameColor.where((v) => v.size == currentSize).toList();
    final pool = keepSize.isNotEmpty ? keepSize : sameColor;
    return _preferInStock(pool);
  }

  static ProductVariant? _variantForSize(
    List<ProductVariant> variants,
    String size,
    String? currentColor,
  ) {
    final sameSize = variants.where((v) => v.size == size).toList();
    if (sameSize.isEmpty) return null;
    final keepColor = sameSize.where((v) => v.color == currentColor).toList();
    final pool = keepColor.isNotEmpty ? keepColor : sameSize;
    return _preferInStock(pool);
  }

  static ProductVariant _preferInStock(List<ProductVariant> variants) {
    for (final variant in variants) {
      if (variant.stockQty > 0) return variant;
    }
    return variants.first;
  }

  static int _clampQuantity(int quantity, int stockQty) {
    if (stockQty <= 0) return 1;
    if (quantity < 1) return 1;
    if (quantity > stockQty) return stockQty;
    return quantity;
  }
}
