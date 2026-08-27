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

  Future<Result<Unit>> signOut();
}
