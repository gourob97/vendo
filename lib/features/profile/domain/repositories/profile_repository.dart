import '../../../../core/error/result.dart';
import '../entities/user_profile.dart';

/// Signed-in user's `users/{uid}` doc (9.1).
abstract class ProfileRepository {
  /// Missing doc is [Failure.notFound] — cubit may fall back to Auth.
  Future<Result<UserProfile>> getProfile();
}
