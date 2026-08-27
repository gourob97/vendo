part of 'register_cubit.dart';

@freezed
sealed class RegisterState with _$RegisterState {
  const factory RegisterState.idle() = RegisterIdle;

  const factory RegisterState.submitting() = RegisterSubmitting;

  const factory RegisterState.error(Failure failure) = RegisterError;
}
