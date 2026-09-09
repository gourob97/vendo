part of 'profile_cubit.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState.loading() = ProfileLoading;

  const factory ProfileState.loaded(
    UserProfile profile, {
    Failure? loadFailure,
  }) = ProfileLoaded;

  const factory ProfileState.error(Failure failure) = ProfileError;
}
