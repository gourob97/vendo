part of 'categories_cubit.dart';

@freezed
sealed class CategoriesState with _$CategoriesState {
  const factory CategoriesState.loading() = CategoriesLoading;

  const factory CategoriesState.loaded(List<Category> categories) =
      CategoriesLoaded;

  const factory CategoriesState.error(Failure failure) = CategoriesError;
}
