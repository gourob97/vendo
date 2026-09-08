part of 'home_cubit.dart';

@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState.loading() = HomeLoading;

  const factory HomeState.loaded(
    List<Product> featured,
    List<Category> categories,
    List<PromoBanner> banners, {
    Failure? refreshFailure,
  }) = HomeLoaded;

  const factory HomeState.error(Failure failure) = HomeError;
}
