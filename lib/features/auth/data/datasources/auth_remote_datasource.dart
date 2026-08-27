import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/error/exceptions.dart';

/// Firebase Auth SDK surface for the auth feature.
///
/// When [firebaseAuth] is null (Firebase not configured), streams emit `null`
/// and mutating calls throw [AuthException].
class AuthRemoteDataSource {
  AuthRemoteDataSource({FirebaseAuth? firebaseAuth}) : _auth = firebaseAuth;

  final FirebaseAuth? _auth;

  Stream<User?> authStateChanges() {
    final auth = _auth;
    if (auth == null) {
      return Stream<User?>.value(null);
    }
    return auth.authStateChanges();
  }

  User? get currentUser => _auth?.currentUser;

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final auth = _requireAuth();
    try {
      await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<void> signOut() async {
    final auth = _requireAuth();
    try {
      await auth.signOut();
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  FirebaseAuth _requireAuth() {
    final auth = _auth;
    if (auth == null) {
      throw const AuthException('Firebase not configured');
    }
    return auth;
  }
}

AppException _mapFirebaseAuthException(FirebaseAuthException e) {
  switch (e.code) {
    case 'network-request-failed':
      return const NetworkException('No internet connection');
    case 'invalid-email':
    case 'user-not-found':
    case 'wrong-password':
    case 'invalid-credential':
    case 'INVALID_LOGIN_CREDENTIALS':
      return const AuthException('Invalid email or password');
    case 'user-disabled':
      return const AuthException('This account has been disabled');
    case 'too-many-requests':
      return const AuthException('Too many attempts. Try again later');
    default:
      return AuthException(e.message ?? 'Authentication failed');
  }
}
