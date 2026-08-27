import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/repositories/auth_repository.dart';

part 'register_cubit.freezed.dart';
part 'register_state.dart';

/// Route-scoped form cubit for email/password sign-up.
///
/// Session after success is owned by [AuthBloc] via `watchAuthState`.
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit({required this.authRepository})
      : super(const RegisterState.idle());

  final AuthRepository authRepository;

  static final _emailPattern = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
  static const _minPasswordLength = 8;

  Future<void> signUp({
    required String displayName,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final trimmedName = displayName.trim();
    final trimmedEmail = email.trim();

    if (trimmedName.isEmpty) {
      emit(const RegisterState.error(Failure.auth('Enter your full name')));
      return;
    }
    if (trimmedEmail.isEmpty || !_emailPattern.hasMatch(trimmedEmail)) {
      emit(const RegisterState.error(Failure.auth('Enter a valid email')));
      return;
    }
    if (password.length < _minPasswordLength) {
      emit(
        const RegisterState.error(
          Failure.auth('Password must be at least 8 characters'),
        ),
      );
      return;
    }
    if (password != confirmPassword) {
      emit(const RegisterState.error(Failure.auth('Passwords do not match')));
      return;
    }

    emit(const RegisterState.submitting());
    final result = await authRepository.signUp(
      displayName: trimmedName,
      email: trimmedEmail,
      password: password,
    );
    if (isClosed) return;
    result.when(
      success: (_) => emit(const RegisterState.idle()),
      failure: (failure) => emit(RegisterState.error(failure)),
    );
  }
}
