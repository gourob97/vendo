part of 'auth_bloc.dart';

@freezed
sealed class AuthState with _$AuthState {
  /// Session not resolved yet — stay on splash.
  const factory AuthState.unknown() = AuthUnknown;

  const factory AuthState.authenticated(AuthUser user) = AuthAuthenticated;

  const factory AuthState.unauthenticated() = AuthUnauthenticated;
}
