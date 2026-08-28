part of 'auth_bloc.dart';

@freezed
sealed class AuthState with _$AuthState {
  /// Session not resolved yet — splash overlay; do not change the URI.
  const factory AuthState.unknown() = AuthUnknown;

  const factory AuthState.authenticated(
    AuthUser user, {
    Failure? signOutError,
  }) = AuthAuthenticated;

  const factory AuthState.unauthenticated() = AuthUnauthenticated;
}
