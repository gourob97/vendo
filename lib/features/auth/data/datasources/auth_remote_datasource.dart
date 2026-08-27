import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';

/// Firebase Auth (+ best-effort user doc) for the auth feature.
///
/// When [firebaseAuth] is null (Firebase not configured), streams emit `null`
/// and mutating calls throw [AuthException].
class AuthRemoteDataSource {
  AuthRemoteDataSource({
    FirebaseAuth? firebaseAuth,
    this._firestore,
  }) : _auth = firebaseAuth;

  final FirebaseAuth? _auth;
  final FirebaseFirestore? _firestore;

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

  Future<void> signUp({
    required String displayName,
    required String email,
    required String password,
  }) async {
    final auth = _requireAuth();
    try {
      final credential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthException('Could not create account');
      }
      await user.updateDisplayName(displayName);
      await _createUserDocument(
        uid: user.uid,
        email: user.email ?? email,
        displayName: displayName,
      );
    } on AuthException {
      rethrow;
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  /// Best-effort profile seed. Auth already succeeded — never fail sign-up.
  Future<void> _createUserDocument({
    required String uid,
    required String email,
    required String displayName,
  }) async {
    final firestore = _firestore;
    if (firestore == null) return;
    try {
      await firestore.collection(AppConstants.usersCollection).doc(uid).set({
        'email': email,
        'displayName': displayName,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (_) {
      // Phase 7 can upsert if this write is missing.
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
    case 'email-already-in-use':
      return const AuthException('An account already exists for this email');
    case 'weak-password':
      return const AuthException('Password is too weak');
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
