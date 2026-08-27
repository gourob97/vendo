import 'package:firebase_auth/firebase_auth.dart';

/// Firebase Auth SDK surface for the auth feature.
///
/// When [firebaseAuth] is null (Firebase not configured), streams emit `null`.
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
}
