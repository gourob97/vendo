import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/repositories/auth_repository.dart';

part 'forgot_password_cubit.freezed.dart';
part 'forgot_password_state.dart';

/// Route-scoped cubit for password reset. Does not change session.
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit({required this.authRepository})
      : super(const ForgotPasswordState.idle());

  final AuthRepository authRepository;

  static final _emailPattern = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

  Future<void> send({required String email}) async {
    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty || !_emailPattern.hasMatch(trimmedEmail)) {
      emit(
        const ForgotPasswordState.error(
          Failure.auth('Enter a valid email'),
        ),
      );
      return;
    }

    emit(const ForgotPasswordState.submitting());
    final result = await authRepository.sendPasswordResetEmail(
      email: trimmedEmail,
    );
    if (isClosed) return;
    result.when(
      success: (_) => emit(
        ForgotPasswordState.sent(maskEmail(trimmedEmail)),
      ),
      failure: (failure) => emit(ForgotPasswordState.error(failure)),
    );
  }

  /// `g***@gmail.com` — first local char + stars + domain.
  static String maskEmail(String email) {
    final at = email.indexOf('@');
    if (at <= 0) return email;
    return '${email[0]}***${email.substring(at)}';
  }
}
