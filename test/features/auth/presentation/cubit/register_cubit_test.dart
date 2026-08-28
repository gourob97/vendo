import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/features/auth/presentation/cubit/register_cubit.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockAuthRepository repo;
  late RegisterCubit cubit;

  setUp(() {
    repo = MockAuthRepository();
    cubit = RegisterCubit(authRepository: repo);
  });

  tearDown(() => cubit.close());

  test('short password emits error and does not call repo', () async {
    await cubit.signUp(
      displayName: 'Ada Lovelace',
      email: 'ada@example.com',
      password: 'short',
      confirmPassword: 'short',
    );

    expect(
      cubit.state,
      const RegisterState.error(
        Failure.auth('Password must be at least 8 characters'),
      ),
    );
    verifyNever(
      () => repo.signUp(
        displayName: any(named: 'displayName'),
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    );
  });

  test('password mismatch emits error and does not call repo', () async {
    await cubit.signUp(
      displayName: 'Ada Lovelace',
      email: 'ada@example.com',
      password: 'password1',
      confirmPassword: 'password2',
    );

    expect(
      cubit.state,
      const RegisterState.error(Failure.auth('Passwords do not match')),
    );
    verifyNever(
      () => repo.signUp(
        displayName: any(named: 'displayName'),
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    );
  });
}
