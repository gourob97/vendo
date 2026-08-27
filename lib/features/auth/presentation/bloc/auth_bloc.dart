import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

/// App-scoped session bloc — drives GoRouter redirects (ARCHITECTURE §6 / §18).
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required this.authRepository,
    this.minSplashDuration = const Duration(milliseconds: 1200),
  }) : super(const AuthState.unknown()) {
    on<AuthStarted>(_onStarted);
    on<AuthSignOutRequested>(_onSignOutRequested);
  }

  final AuthRepository authRepository;
  final Duration minSplashDuration;

  Future<void> _onStarted(
    AuthStarted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.unknown());

    final authStream = authRepository.watchAuthState().asBroadcastStream();

    // Session first emission + brand minimum (~1–2s per UI_SPECS §1.5).
    final userFuture = authStream.first;
    await Future.wait<void>([
      userFuture.then((_) {}),
      Future<void>.delayed(minSplashDuration),
    ]);
    emit(_mapUser(await userFuture));

    // Keep listening for sign-in / sign-out.
    await emit.forEach<AuthUser?>(
      authStream,
      onData: _mapUser,
    );
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> _,
  ) async {
    // Ignore Result: success → auth stream emits null; failure → stay signed in.
    await authRepository.signOut();
  }

  AuthState _mapUser(AuthUser? user) {
    if (user == null) return const AuthState.unauthenticated();
    return AuthState.authenticated(user);
  }
}
