import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/features/auth/presentation/cubit/forgot_password_cubit.dart';

import '../../../../helpers/mocks.dart';

void main() {
  test('maskEmail hides the local part after the first character', () {
    expect(ForgotPasswordCubit.maskEmail('gourob@gmail.com'), 'g***@gmail.com');
  });

  test('invalid email emits error and does not call repo', () async {
    final repo = MockAuthRepository();
    final cubit = ForgotPasswordCubit(authRepository: repo);

    await cubit.send(email: 'not-an-email');

    expect(
      cubit.state,
      const ForgotPasswordState.error(Failure.auth('Enter a valid email')),
    );
    await cubit.close();
  });
}
