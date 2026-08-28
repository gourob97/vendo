import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/auth/data/repositories/auth_repository_impl.dart';

import '../../../helpers/mocks.dart';

void main() {
  late MockAuthRemoteDataSource dataSource;
  late AuthRepositoryImpl repo;

  setUp(() {
    dataSource = MockAuthRemoteDataSource();
    repo = AuthRepositoryImpl(dataSource);
  });

  test('AuthException maps to Failure.auth', () async {
    when(
      () => dataSource.signInWithEmail(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenThrow(const AuthException('Invalid email or password'));

    final result = await repo.signInWithEmail(
      email: 'a@b.com',
      password: 'x',
    );

    expect(
      result,
      const Result<Unit>.failure(
        Failure.auth('Invalid email or password'),
      ),
    );
  });

  test('AuthCancelledException maps to success', () async {
    when(() => dataSource.signInWithGoogle()).thenThrow(
      const AuthCancelledException(),
    );

    final result = await repo.signInWithGoogle();

    expect(result, const Result<Unit>.success(Unit()));
  });
}
