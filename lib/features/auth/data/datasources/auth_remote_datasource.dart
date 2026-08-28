import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';

/// Firebase Auth (+ Google + best-effort user doc) for the auth feature.
///
/// When [firebaseAuth] is null (Firebase not configured), streams emit `null`
/// and mutating calls throw [AuthException].
class AuthRemoteDataSource {
  AuthRemoteDataSource({
    FirebaseAuth? firebaseAuth,
    this._firestore,
    GoogleSignIn? googleSignIn,
  })  : _auth = firebaseAuth,
        _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final FirebaseAuth? _auth;
  final FirebaseFirestore? _firestore;
  final GoogleSignIn _googleSignIn;

  Stream<User?> authStateChanges() {
    final auth = _auth;
    if (auth == null) {
      return Stream<User?>.value(null);
    }
    // userChanges includes profile updates (displayName), not just sign-in/out.
    return auth.userChanges();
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

  /// Upserts `users/{uid}` if the current Auth user has no profile doc.
  /// Auth already succeeded — never throws after retries.
  Future<void> ensureCurrentUserDocument() async {
    final user = currentUser;
    if (user == null) return;
    try {
      await _ensureUserDocument(user: user, isNewUser: false);
    } catch (_) {
      try {
        await _ensureUserDocument(user: user, isNewUser: false);
      } catch (_) {
        // Next authenticated session retries via AuthBloc.
      }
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

    Future<void> write() {
      return firestore.collection(AppConstants.usersCollection).doc(uid).set({
        'email': email,
        'displayName': displayName,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    try {
      await write();
    } catch (_) {
      try {
        await write();
      } catch (_) {
        // AuthBloc.ensureUserProfile retries on the next authenticated session.
      }
    }
  }

  /// Creates the profile doc only for first-time Google users (or if missing).
  Future<void> _ensureUserDocument({
    required User user,
    required bool isNewUser,
  }) async {
    final email = user.email ?? '';
    final displayName = user.displayName ?? '';
    if (isNewUser) {
      await _createUserDocument(
        uid: user.uid,
        email: email,
        displayName: displayName,
      );
      return;
    }
    final firestore = _firestore;
    if (firestore == null) return;
    final snap = await firestore
        .collection(AppConstants.usersCollection)
        .doc(user.uid)
        .get();
    if (!snap.exists) {
      await _createUserDocument(
        uid: user.uid,
        email: email,
        displayName: displayName,
      );
    }
  }

  Future<void> signInWithGoogle() async {
    final auth = _requireAuth();
    try {
      final account = await _googleSignIn.authenticate(
        scopeHint: const ['email', 'profile'],
      );
      final idToken = account.authentication.idToken;
      if (idToken == null) {
        throw const AuthException('Google sign-in failed');
      }
      final userCredential = await auth.signInWithCredential(
        GoogleAuthProvider.credential(idToken: idToken),
      );
      final user = userCredential.user;
      if (user == null) {
        throw const AuthException('Google sign-in failed');
      }
      await _ensureUserDocument(
        user: user,
        isNewUser: userCredential.additionalUserInfo?.isNewUser ?? false,
      );
    } on AuthException {
      rethrow;
    } on AuthCancelledException {
      rethrow;
    } on GoogleSignInException catch (e) {
      throw _mapGoogleSignInException(e);
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    final auth = _requireAuth();
    try {
      await auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return;
      }
      throw _mapFirebaseAuthException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<void> signOut() async {
    final auth = _requireAuth();
    try {
      try {
        await _googleSignIn.signOut();
      } catch (_) {
        // Email-only sessions have no Google account to clear.
      }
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
    case 'account-exists-with-different-credential':
      return const AuthException(
        'This email is already used with a password',
      );
    default:
      return const AuthException('Authentication failed');
  }
}

AppException _mapGoogleSignInException(GoogleSignInException e) {
  switch (e.code) {
    case GoogleSignInExceptionCode.canceled:
    case GoogleSignInExceptionCode.interrupted:
      return const AuthCancelledException();
    case GoogleSignInExceptionCode.clientConfigurationError:
    case GoogleSignInExceptionCode.providerConfigurationError:
      return AuthException(
        e.description ?? 'Google Sign-In is not configured',
      );
    case GoogleSignInExceptionCode.uiUnavailable:
      return const AuthException('Google Sign-In UI is unavailable');
    case GoogleSignInExceptionCode.userMismatch:
      return const AuthException('Google account does not match this session');
    case GoogleSignInExceptionCode.unknownError:
      return AuthException(e.description ?? 'Google sign-in failed');
  }
}
