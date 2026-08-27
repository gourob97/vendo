import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/error/exceptions.dart';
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

  AuthUser? _mapUser(User? user) {
    if (user == null) return null;
    return AuthUser(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
    );
  }
}
