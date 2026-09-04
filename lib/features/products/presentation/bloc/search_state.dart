part of 'search_bloc.dart';

@freezed
sealed class SearchState with _$SearchState {
  const factory SearchState.idle() = SearchIdle;

  const factory SearchState.loading() = SearchLoading;

  const factory SearchState.loaded({
    required List<Product> products,
    required String query,
  }) = SearchLoaded;

  const factory SearchState.error({
    required Failure failure,
    required String query,
  }) = SearchError;
}
