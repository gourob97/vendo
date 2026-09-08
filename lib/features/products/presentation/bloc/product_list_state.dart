part of 'product_list_bloc.dart';

@freezed
sealed class ProductListState with _$ProductListState {
  const ProductListState._();

  const factory ProductListState.loading({
    @Default(ProductSort.newest) ProductSort sort,
  }) = ProductListLoading;

  const factory ProductListState.loaded({
    required List<Product> products,
    String? nextCursor,
    @Default(ProductSort.newest) ProductSort sort,
    @Default(false) bool isLoadingMore,
    Failure? loadMoreFailure,
  }) = ProductListLoaded;

  const factory ProductListState.error(
    Failure failure, {
    @Default(ProductSort.newest) ProductSort sort,
  }) = ProductListError;

  ProductSort get selectedSort => switch (this) {
    ProductListLoading(:final sort) => sort,
    ProductListLoaded(:final sort) => sort,
    ProductListError(:final sort) => sort,
  };
}
