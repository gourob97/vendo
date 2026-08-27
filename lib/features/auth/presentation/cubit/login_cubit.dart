import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/repositories/auth_repository.dart';

part 'login_cubit.freezed.dart';
part 'login_state.dart';

/// Route-scoped form cubit for email/password and Google sign-in.
///
/// Session after success is owned by [AuthBloc] via `watchAuthState`.
class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.authRepository}) : super(const LoginState.idle());

  final AuthRepository authRepository;

  static final _emailPattern = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty ||
        !_emailPattern.hasMatch(trimmedEmail) ||
        password.isEmpty) {
      emit(
        const LoginState.error(
          Failure.auth('Enter a valid email and password'),
        ),
      );
      return;
    }

    emit(const LoginState.submitting());
    final result = await authRepository.signInWithEmail(
      email: trimmedEmail,
      password: password,
    );
    if (isClosed) return;
    result.when(
      success: (_) => emit(const LoginState.idle()),
      failure: (failure) => emit(LoginState.error(failure)),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const LoginState.submittingGoogle());
    final result = await authRepository.signInWithGoogle();
    if (isClosed) return;
    result.when(
      success: (_) => emit(const LoginState.idle()),
      failure: (failure) => emit(LoginState.error(failure)),
    );
  }
}
