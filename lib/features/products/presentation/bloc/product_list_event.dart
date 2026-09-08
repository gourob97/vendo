part of 'product_list_bloc.dart';

@freezed
sealed class ProductListEvent with _$ProductListEvent {
  const factory ProductListEvent.started() = ProductListStarted;

  const factory ProductListEvent.loadMoreRequested() =
      ProductListLoadMoreRequested;

  const factory ProductListEvent.retried() = ProductListRetried;

  const factory ProductListEvent.sortChanged(ProductSort sort) =
      ProductListSortChanged;

  const factory ProductListEvent.filtersChanged(ProductFilter filter) =
      ProductListFiltersChanged;

  const factory ProductListEvent.filtersCleared() = ProductListFiltersCleared;
}
