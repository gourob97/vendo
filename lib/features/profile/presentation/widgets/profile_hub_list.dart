import 'package:flutter/material.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';

/// Grouped hub rows (9.5). Addresses / Wishlist / Settings stay unwired until later phases.
class ProfileHubList extends StatelessWidget {
  const ProfileHubList({
    super.key,
    required this.onOrders,
    required this.onWishlist,
    required this.onAddresses,
    required this.onSettings,
  });

  final VoidCallback onOrders;
  final VoidCallback onWishlist;
  final VoidCallback onAddresses;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    return _ProfileGroupCard(
      children: [
        _HubTile(
          icon: Icons.receipt_long_outlined,
          label: 'My Orders',
          onTap: onOrders,
        ),
        _HubTile(
          icon: Icons.favorite_outline,
          label: 'Wishlist',
          onTap: onWishlist,
        ),
        _HubTile(
          icon: Icons.location_on_outlined,
          label: 'Addresses',
          onTap: onAddresses,
        ),
        _HubTile(
          icon: Icons.settings_outlined,
          label: 'Settings',
          onTap: onSettings,
          showDivider: false,
        ),
      ],
    );
  }
}

class ProfileGroupCard extends StatelessWidget {
  const ProfileGroupCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return _ProfileGroupCard(children: children);
  }
}

class _ProfileGroupCard extends StatelessWidget {
  const _ProfileGroupCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
      child: Material(
        color: colors.surfaceContainerLowest,
        borderRadius: AppRadii.borderMd,
        clipBehavior: Clip.antiAlias,
        child: Column(children: children),
      ),
    );
  }
}

class _HubTile extends StatelessWidget {
  const _HubTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.showDivider = true,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        ListTile(
          minTileHeight: 56,
          leading: Icon(icon, color: colors.onSurfaceVariant),
          title: Text(label),
          trailing: Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
          onTap: onTap,
        ),
        if (showDivider)
          Divider(height: 1, indent: 56, color: colors.outlineVariant),
      ],
    );
  }
}
