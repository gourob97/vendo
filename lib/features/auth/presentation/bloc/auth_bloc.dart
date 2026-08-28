import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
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
  final StreamController<Failure> _signOutFailures =
      StreamController<Failure>.broadcast();

  AuthUser? _latestUser;
  String? _ensuredUid;

  @override
  Future<void> close() async {
    await _signOutFailures.close();
    return super.close();
  }

  Future<void> _onStarted(
    AuthStarted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.unknown());

    await emit.forEach<Object?>(
      _sessionEventsWithSplash(),
      onData: _onSessionEvent,
      onError: (_, _) => const AuthState.unauthenticated(),
    );

    if (state is AuthUnknown) {
      emit(const AuthState.unauthenticated());
    }
  }

  AuthState _onSessionEvent(Object? sessionEvent) {
    if (sessionEvent is Failure) {
      final user = _latestUser;
      if (user == null) return state;
      return AuthState.authenticated(user, signOutError: sessionEvent);
    }

    final user = sessionEvent as AuthUser?;
    _latestUser = user;

    if (user == null) {
      _ensuredUid = null;
    } else if (user.uid != _ensuredUid) {
      _ensuredUid = user.uid;
      unawaited(authRepository.ensureUserProfile());
    }

    return _mapUser(user);
  }

  Stream<Object?> _sessionEventsWithSplash() async* {
    var isFirst = true;
    final stopwatch = Stopwatch()..start();
    await for (final sessionEvent in _sessionEvents()) {
      if (isFirst) {
        isFirst = false;
        final remaining = minSplashDuration - stopwatch.elapsed;
        if (remaining > Duration.zero) {
          await Future<void>.delayed(remaining);
        }
      }
      yield sessionEvent;
    }
  }

  Stream<Object?> _sessionEvents() {
    return Stream<Object?>.multi((listener) {
      final authSub = authRepository.watchAuthState().listen(
        listener.add,
        onError: listener.addError,
      );
      final failSub = _signOutFailures.stream.listen(listener.add);
      listener
        ..onPause = () {
          authSub.pause();
          failSub.pause();
        }
        ..onResume = () {
          authSub.resume();
          failSub.resume();
        }
        ..onCancel = () {
          unawaited(authSub.cancel());
          unawaited(failSub.cancel());
        };
    });
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> _,
  ) async {
    final result = await authRepository.signOut();
    result.when(
      success: (_) {},
      failure: (failure) {
        if (!_signOutFailures.isClosed) {
          _signOutFailures.add(failure);
        }
      },
    );
  }

  AuthState _mapUser(AuthUser? user) {
    if (user == null) return const AuthState.unauthenticated();
    return AuthState.authenticated(user);
  }
}
