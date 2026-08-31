import 'package:flutter/material.dart';

import '../shared/theme/app_colors.dart';
import '../shared/theme/app_radii.dart';
import '../shared/theme/app_spacing.dart';
import '../shared/widgets/app_snackbar.dart';

/// Temporary living styleguide — not a product feature.
///
/// Open from Profile → Theme gallery. Shared widgets live in `shared/widgets/`.
class ThemeGalleryPage extends StatefulWidget {
  const ThemeGalleryPage({super.key, required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  @override
  State<ThemeGalleryPage> createState() => _ThemeGalleryPageState();
}

class _ThemeGalleryPageState extends State<ThemeGalleryPage> {
  int _quantity = 1;
  int _navIndex = 0;
  bool _chipSelected = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: Navigator.of(context).canPop()
            ? const BackButton()
            : const Icon(Icons.menu),
        title: Text(
          'Vendo',
          style: theme.textTheme.titleLarge?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light' : 'Switch to dark',
            onPressed: widget.onToggleTheme,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
          const IconButton(onPressed: null, icon: Icon(Icons.search)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.stackLg),
        children: [
          _OfflineBanner(),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.marginMobile),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SectionTitle('Buttons'),
                const SizedBox(height: AppSpacing.stackSm),
                FilledButton(
                  onPressed: () {},
                  child: const Text('Add to Cart'),
                ),
                const SizedBox(height: AppSpacing.stackSm),
                OutlinedButton(onPressed: () {}, child: const Text('Buy Now')),
                const SizedBox(height: AppSpacing.stackSm),
                TextButton(onPressed: () {}, child: const Text('Learn More')),
                const SizedBox(height: AppSpacing.stackSm),
                const FilledButton(
                  onPressed: null,
                  child: Text('Out of Stock'),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                _SectionTitle('Inputs'),
                const SizedBox(height: AppSpacing.stackSm),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Search products',
                    hintText: 'Type something...',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                _SectionTitle('Product cards'),
                const SizedBox(height: AppSpacing.stackSm),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _SampleProductCard(
                        title: 'Premium Wireless Over-Ear Headphones',
                        price: '\$299.00',
                        rating: '4.9',
                        reviews: '120',
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterMobile),
                    Expanded(
                      child: _SampleProductCard(
                        title: 'Smartwatch Series X - Titanium Edition',
                        price: '\$449.00',
                        rating: '4.7',
                        reviews: '85',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.stackLg),
                _SectionTitle('Chips, status & controls'),
                const SizedBox(height: AppSpacing.stackSm),
                Wrap(
                  spacing: AppSpacing.stackSm,
                  runSpacing: AppSpacing.stackSm,
                  children: [
                    FilterChip(
                      label: const Text('Selected'),
                      selected: _chipSelected,
                      onSelected: (value) {
                        setState(() => _chipSelected = value);
                      },
                      showCheckmark: false,
                      labelStyle: theme.textTheme.labelMedium?.copyWith(
                        color: _chipSelected
                            ? colors.onSecondary
                            : colors.onSurfaceVariant,
                      ),
                      selectedColor: colors.secondary,
                      backgroundColor: colors.surfaceContainerHighest,
                    ),
                    FilterChip(
                      label: const Text('Unselected'),
                      selected: false,
                      onSelected: (_) {},
                      showCheckmark: false,
                    ),
                    FilterChip(
                      label: const Text('Electronics'),
                      selected: false,
                      onSelected: (_) {},
                      showCheckmark: false,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.stackMd),
                Wrap(
                  spacing: AppSpacing.stackSm,
                  runSpacing: AppSpacing.stackSm,
                  children: [
                    _StatusBadge(
                      label: 'Placed',
                      background: isDark
                          ? AppColors.statusPlacedBgDark
                          : AppColors.statusPlacedBg,
                      foreground: isDark
                          ? AppColors.statusPlacedFgDark
                          : AppColors.statusPlacedFg,
                    ),
                    _StatusBadge(
                      label: 'Shipped',
                      background: isDark
                          ? AppColors.statusShippedBgDark
                          : AppColors.statusShippedBg,
                      foreground: isDark
                          ? AppColors.statusShippedFgDark
                          : AppColors.statusShippedFg,
                    ),
                    _StatusBadge(
                      label: 'Delivered',
                      background: isDark
                          ? AppColors.statusDeliveredBgDark
                          : AppColors.statusDeliveredBg,
                      foreground: isDark
                          ? AppColors.statusDeliveredFgDark
                          : AppColors.statusDeliveredFg,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.stackMd),
                _QuantityStepper(
                  quantity: _quantity,
                  onDecrement: () {
                    if (_quantity > 1) {
                      setState(() => _quantity--);
                    }
                  },
                  onIncrement: () => setState(() => _quantity++),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                _SectionTitle('Feedback'),
                const SizedBox(height: AppSpacing.stackSm),
                OutlinedButton(
                  onPressed: () => AppSnackBar.success(
                    context,
                    message: 'Added to cart',
                    actionLabel: 'View Cart',
                    onAction: () {},
                  ),
                  child: const Text('Success SnackBar'),
                ),
                const SizedBox(height: AppSpacing.stackSm),
                OutlinedButton(
                  onPressed: () => AppSnackBar.undo(
                    context,
                    message: 'Item removed',
                    actionLabel: 'Undo',
                    onAction: () {},
                  ),
                  child: const Text('Undo SnackBar'),
                ),
                const SizedBox(height: AppSpacing.stackSm),
                OutlinedButton(
                  onPressed: () => AppSnackBar.error(
                    context,
                    message: 'Something went wrong',
                  ),
                  child: const Text('Error SnackBar'),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                _SectionTitle('Typography'),
                const SizedBox(height: AppSpacing.stackSm),
                Text('Display Large', style: theme.textTheme.displayLarge),
                Text('Headline Medium', style: theme.textTheme.headlineMedium),
                Text('Headline Small', style: theme.textTheme.headlineSmall),
                Text('Title Large', style: theme.textTheme.titleLarge),
                Text(
                  'Body Large — primary reading size',
                  style: theme.textTheme.bodyLarge,
                ),
                Text('Body Medium', style: theme.textTheme.bodyMedium),
                Text('Label Medium', style: theme.textTheme.labelMedium),
                Text('Caption / body small', style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (index) {
          setState(() => _navIndex = index);
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: 'Categories',
          ),
          NavigationDestination(
            icon: Badge(
              backgroundColor: AppColors.cartBadge,
              label: const Text('2'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            selectedIcon: Badge(
              backgroundColor: AppColors.cartBadge,
              label: const Text('2'),
              child: const Icon(Icons.shopping_bag),
            ),
            label: 'Cart',
          ),
          const NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.headlineSmall);
  }
}

class _OfflineBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.offlineBanner,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.marginMobile,
          vertical: AppSpacing.stackSm,
        ),
        child: Row(
          children: [
            const Icon(
              Icons.wifi_off,
              size: 18,
              color: AppColors.offlineBannerForeground,
            ),
            const SizedBox(width: AppSpacing.stackSm),
            Text(
              "You're offline",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.offlineBannerForeground,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SampleProductCard extends StatelessWidget {
  const _SampleProductCard({
    required this.title,
    required this.price,
    required this.rating,
    required this.reviews,
  });

  final String title;
  final String price;
  final String rating;
  final String reviews;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ColoredBox(
                  color: colors.surfaceContainerHighest,
                  child: Icon(
                    Icons.headphones,
                    size: 48,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Material(
                    color: colors.surface.withValues(alpha: 0.9),
                    shape: const CircleBorder(),
                    child: const InkWell(
                      customBorder: CircleBorder(),
                      onTap: null,
                      child: Padding(
                        padding: EdgeInsets.all(6),
                        child: Icon(
                          Icons.favorite_border,
                          size: 18,
                          color: AppColors.cartBadge,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.stackSm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      size: 14,
                      color: AppColors.ratingStar,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$rating ($reviews)',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  price,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadii.borderFull,
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: AppRadii.borderInteractive,
        border: Border.all(color: colors.outlineVariant),
        color: theme.cardTheme.color ?? colors.surface,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: onDecrement,
            icon: Icon(Icons.remove, color: colors.primary),
          ),
          SizedBox(
            width: 32,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge,
            ),
          ),
          IconButton(
            onPressed: onIncrement,
            icon: Icon(Icons.add, color: colors.primary),
          ),
        ],
      ),
    );
  }
}
