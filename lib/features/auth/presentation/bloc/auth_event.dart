part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  /// Bootstrap session watch + minimum splash delay.
  const factory AuthEvent.started() = AuthStarted;

  /// Firebase sign-out; session flip comes from [AuthRepository.watchAuthState].
  const factory AuthEvent.signOutRequested() = AuthSignOutRequested;
}
