part of 'search_bloc.dart';

@freezed
sealed class SearchState with _$SearchState {
  const SearchState._();

  const factory SearchState.idle({
    @Default(ProductFilter.empty) ProductFilter filter,
  }) = SearchIdle;

  const factory SearchState.loading({
    @Default(ProductFilter.empty) ProductFilter filter,
  }) = SearchLoading;

  const factory SearchState.loaded({
    required List<Product> products,
    required String query,
    @Default(ProductFilter.empty) ProductFilter filter,
  }) = SearchLoaded;

  const factory SearchState.error({
    required Failure failure,
    required String query,
    @Default(ProductFilter.empty) ProductFilter filter,
  }) = SearchError;

  ProductFilter get selectedFilter => switch (this) {
    SearchIdle(:final filter) => filter,
    SearchLoading(:final filter) => filter,
    SearchLoaded(:final filter) => filter,
    SearchError(:final filter) => filter,
  };
}
