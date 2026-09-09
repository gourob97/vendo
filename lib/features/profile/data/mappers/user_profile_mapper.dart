import '../../domain/entities/user_profile.dart';
import '../models/user_profile_dto.dart';

abstract final class UserProfileMapper {
  static UserProfile toEntity(UserProfileDto dto) {
    return UserProfile(
      uid: dto.uid,
      email: dto.email,
      displayName: dto.displayName,
      photoUrl: dto.photoUrl,
    );
  }
}
