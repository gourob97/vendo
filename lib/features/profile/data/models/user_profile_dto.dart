/// Firestore shape for `users/{uid}`.
class UserProfileDto {
  const UserProfileDto({
    required this.uid,
    required this.email,
    this.displayName = '',
    this.photoUrl,
  });

  final String uid;
  final String email;
  final String displayName;
  final String? photoUrl;

  factory UserProfileDto.fromJson(String uid, Map<String, dynamic> json) {
    return UserProfileDto(
      uid: uid,
      email: json['email'] as String? ?? '',
      displayName: json['displayName'] as String? ?? '',
      photoUrl: _readOptionalString(json['photoUrl']),
    );
  }

  static String? _readOptionalString(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
