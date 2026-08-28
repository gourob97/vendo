import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  final AuthRemoteDataSource _dataSource;

  @override
  Stream<AuthUser?> watchAuthState() {
    try {
      return _dataSource.authStateChanges().map(_mapUser);
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Auth stream failed');
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  AuthUser? get currentUser => _mapUser(_dataSource.currentUser);

  @override
  Future<Result<Unit>> signInWithEmail({
    required String email,
    required String password,
  }) {
    return _guard(
      () => _dataSource.signInWithEmail(email: email, password: password),
    );
  }

  @override
  Future<Result<Unit>> signUp({
    required String displayName,
    required String email,
    required String password,
  }) {
    return _guard(
      () => _dataSource.signUp(
        displayName: displayName,
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Result<Unit>> signInWithGoogle() {
    return _guard(_dataSource.signInWithGoogle);
  }

  @override
  Future<Result<Unit>> sendPasswordResetEmail({required String email}) {
    return _guard(
      () => _dataSource.sendPasswordResetEmail(email: email),
    );
  }

  @override
  Future<Result<Unit>> signOut() {
    return _guard(_dataSource.signOut);
  }

  @override
  Future<Result<Unit>> ensureUserProfile() {
    return _guard(_dataSource.ensureCurrentUserDocument);
  }

  Future<Result<Unit>> _guard(Future<void> Function() action) async {
    try {
      await action();
      return const Result.success(Unit());
    } on AuthCancelledException {
      return const Result.success(Unit());
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }

  AuthUser? _mapUser(User? user) {
    if (user == null) return null;
    return AuthUser(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
    );
  }
}
