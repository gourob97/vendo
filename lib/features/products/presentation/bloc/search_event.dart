part of 'search_bloc.dart';

@freezed
sealed class SearchEvent with _$SearchEvent {
  const factory SearchEvent.queryChanged(String text) = SearchQueryChanged;

  const factory SearchEvent.cleared() = SearchCleared;

  const factory SearchEvent.retried() = SearchRetried;
}
