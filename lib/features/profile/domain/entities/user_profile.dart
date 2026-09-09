/// Account header on Profile (9.1) — never a Firestore document.
class UserProfile {
  const UserProfile({
    required this.uid,
    required this.email,
    this.displayName = '',
    this.photoUrl,
  });

  final String uid;
  final String email;
  final String displayName;
  final String? photoUrl;

  bool get hasPhoto {
    final url = photoUrl?.trim();
    return url != null && url.isNotEmpty;
  }

  /// Avatar fallback: first letters of the name, else email, else "?".
  String get initials {
    final name = displayName.trim();
    if (name.isNotEmpty) {
      final parts = name
          .split(RegExp(r'\s+'))
          .where((part) => part.isNotEmpty)
          .toList();
      if (parts.length >= 2) {
        return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
      }
      return parts[0][0].toUpperCase();
    }
    final mail = email.trim();
    if (mail.isNotEmpty) return mail[0].toUpperCase();
    return '?';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is UserProfile &&
            other.uid == uid &&
            other.email == email &&
            other.displayName == displayName &&
            other.photoUrl == photoUrl;
  }

  @override
  int get hashCode => Object.hash(uid, email, displayName, photoUrl);
}
