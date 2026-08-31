part of 'product_list_bloc.dart';

@freezed
sealed class ProductListState with _$ProductListState {
  const factory ProductListState.loading() = ProductListLoading;

  const factory ProductListState.loaded({
    required List<Product> products,
    String? nextCursor,
    @Default(false) bool isLoadingMore,
    Failure? loadMoreFailure,
  }) = ProductListLoaded;

  const factory ProductListState.error(Failure failure) = ProductListError;
}
