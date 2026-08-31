part of 'product_detail_cubit.dart';

@freezed
sealed class ProductDetailState with _$ProductDetailState {
  const factory ProductDetailState.loading() = ProductDetailLoading;

  const factory ProductDetailState.loaded({
    required ProductDetail product,
    required ProductVariant selectedVariant,
    String? selectedColor,
    String? selectedSize,
    @Default(1) int quantity,
    @Default(0) int addToCartSignal,
  }) = ProductDetailLoaded;

  const factory ProductDetailState.error(Failure failure) = ProductDetailError;
}
