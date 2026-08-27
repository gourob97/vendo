part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  /// Bootstrap session watch + minimum splash delay.
  const factory AuthEvent.started() = AuthStarted;
}
