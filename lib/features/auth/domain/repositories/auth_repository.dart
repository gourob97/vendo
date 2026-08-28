import '../entities/auth_user.dart';
import '../../../../core/error/result.dart';

/// Session + auth operations.
abstract class AuthRepository {
  /// Emits the current user on subscribe, then on every auth change.
  Stream<AuthUser?> watchAuthState();

  /// Sync snapshot — may be stale until the first [watchAuthState] event.
  AuthUser? get currentUser;

  /// Email/password sign-in. Success has no payload; session comes from
  /// [watchAuthState].
  Future<Result<Unit>> signInWithEmail({
    required String email,
    required String password,
  });

  /// Email/password sign-up. Writes `users/{uid}` after Auth succeeds
  /// (retry once; never fails the Auth account). Session still comes from
  /// [watchAuthState].
  Future<Result<Unit>> signUp({
    required String displayName,
    required String email,
    required String password,
  });

  /// Google OAuth. New users get a `users/{uid}` doc best-effort.
  /// Session still comes from [watchAuthState].
  Future<Result<Unit>> signInWithGoogle();

  /// Sends a password-reset email. Unknown emails succeed so we do not
  /// reveal whether an account exists.
  Future<Result<Unit>> sendPasswordResetEmail({required String email});

  Future<Result<Unit>> signOut();

  /// Creates `users/{uid}` if the signed-in user has no profile doc.
  /// Missing session is success. Write failures are mapped, not thrown.
  Future<Result<Unit>> ensureUserProfile();
}
