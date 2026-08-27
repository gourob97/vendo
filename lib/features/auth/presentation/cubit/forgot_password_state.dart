part of 'forgot_password_cubit.dart';

@freezed
sealed class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState.idle() = ForgotPasswordIdle;

  const factory ForgotPasswordState.submitting() = ForgotPasswordSubmitting;

  const factory ForgotPasswordState.sent(String maskedEmail) =
      ForgotPasswordSent;

  const factory ForgotPasswordState.error(Failure failure) =
      ForgotPasswordError;
}
