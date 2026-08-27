part of 'login_cubit.dart';

@freezed
sealed class LoginState with _$LoginState {
  const factory LoginState.idle() = LoginIdle;

  const factory LoginState.submitting() = LoginSubmitting;

  const factory LoginState.error(Failure failure) = LoginError;
}
