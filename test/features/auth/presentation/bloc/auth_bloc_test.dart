import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/auth/domain/entities/auth_user.dart';
import 'package:vendo/features/auth/presentation/bloc/auth_bloc.dart';

import '../../../../helpers/mocks.dart';

void main() {
  const user = AuthUser(uid: 'u1', email: 'ada@example.com');

  late MockAuthRepository repo;

  setUp(() {
    repo = MockAuthRepository();
    when(() => repo.ensureUserProfile()).thenAnswer(
      (_) async => const Result.success(Unit()),
    );
  });

  blocTest<AuthBloc, AuthState>(
    'emits unauthenticated after splash when session is null',
    build: () {
      when(() => repo.watchAuthState()).thenAnswer((_) => Stream.value(null));
      return AuthBloc(
        authRepository: repo,
        minSplashDuration: Duration.zero,
      );
    },
    act: (bloc) => bloc.add(const AuthEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const AuthState.unknown(),
      const AuthState.unauthenticated(),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'emits unauthenticated when the auth stream errors',
    build: () {
      when(() => repo.watchAuthState()).thenAnswer(
        (_) => Stream<AuthUser?>.error(Exception('stream failed')),
      );
      return AuthBloc(
        authRepository: repo,
        minSplashDuration: Duration.zero,
      );
    },
    act: (bloc) => bloc.add(const AuthEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const AuthState.unknown(),
      const AuthState.unauthenticated(),
    ],
  );

  test('sign-out failure stays authenticated with signOutError', () async {
    final controller = StreamController<AuthUser?>.broadcast();
    when(() => repo.watchAuthState()).thenAnswer((_) => controller.stream);
    when(() => repo.signOut()).thenAnswer(
      (_) async => const Result.failure(Failure.network()),
    );

    final bloc = AuthBloc(
      authRepository: repo,
      minSplashDuration: Duration.zero,
    );
    final states = <AuthState>[];
    final sub = bloc.stream.listen(states.add);

    bloc.add(const AuthEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 10));
    controller.add(user);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const AuthEvent.signOutRequested());
    await Future<void>.delayed(const Duration(milliseconds: 30));

    expect(
      states.last,
      const AuthState.authenticated(user, signOutError: Failure.network()),
    );

    await sub.cancel();
    await bloc.close();
    await controller.close();
  });
}
