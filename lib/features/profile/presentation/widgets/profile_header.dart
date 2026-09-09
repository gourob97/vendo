import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';
import '../../domain/entities/user_profile.dart';

/// Circular avatar + name + email (9.1). Display-only until 9.2.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.profile});

  static const double avatarSize = 80;

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final name = profile.displayName.trim();
    final title = name.isNotEmpty ? name : profile.email;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
      child: Column(
        children: [
          _ProfileAvatar(profile: profile),
          const SizedBox(height: AppSpacing.stackMd),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.stackSm),
          Text(
            profile.email,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final initials = _InitialsCircle(profile: profile);

    if (!profile.hasPhoto) return initials;

    return ClipOval(
      child: SizedBox(
        width: ProfileHeader.avatarSize,
        height: ProfileHeader.avatarSize,
        child: Image.network(
          profile.photoUrl!,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => initials,
        ),
      ),
    );
  }
}

class _InitialsCircle extends StatelessWidget {
  const _InitialsCircle({required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return CircleAvatar(
      radius: ProfileHeader.avatarSize / 2,
      backgroundColor: colors.primaryContainer,
      child: Text(
        profile.initials,
        style: theme.textTheme.headlineSmall?.copyWith(
          color: colors.onPrimaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
