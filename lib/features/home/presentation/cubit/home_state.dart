part of 'home_cubit.dart';

@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState.loading() = HomeLoading;

  const factory HomeState.loaded(List<Product> featured) = HomeLoaded;

  const factory HomeState.error(Failure failure) = HomeError;
}
