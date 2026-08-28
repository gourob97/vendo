import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/auth/presentation/cubit/login_cubit.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockAuthRepository repo;
  late LoginCubit cubit;

  setUp(() {
    repo = MockAuthRepository();
    cubit = LoginCubit(authRepository: repo);
  });

  tearDown(() => cubit.close());

  test('empty email emits auth failure and does not call repo', () async {
    await cubit.signIn(email: '', password: 'secret');

    expect(
      cubit.state,
      const LoginState.error(
        Failure.auth('Enter a valid email and password'),
      ),
    );
    verifyNever(
      () => repo.signInWithEmail(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    );
  });

  test('valid credentials call repo and return to idle on success', () async {
    when(
      () => repo.signInWithEmail(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => const Result.success(Unit()));

    await cubit.signIn(email: 'a@b.com', password: 'secret');

    expect(cubit.state, const LoginState.idle());
    verify(
      () => repo.signInWithEmail(email: 'a@b.com', password: 'secret'),
    ).called(1);
  });
}
