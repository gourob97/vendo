import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../domain/entities/promo_banner.dart';

/// Home promotional carousel (2.3). Hidden by the parent when [banners] is empty.
class PromoBannerCarousel extends StatefulWidget {
  const PromoBannerCarousel({
    super.key,
    required this.banners,
    this.onBannerTap,
  });

  static const double height = 160;
  static const Duration autoPlayInterval = Duration(seconds: 4);

  final List<PromoBanner> banners;
  final ValueChanged<PromoBanner>? onBannerTap;

  @override
  State<PromoBannerCarousel> createState() => _PromoBannerCarouselState();
}

class _PromoBannerCarouselState extends State<PromoBannerCarousel> {
  late final PageController _controller;
  Timer? _timer;
  int _index = 0;
  var _userDragging = false;
  var _autoPlay = false;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAutoPlay();
  }

  @override
  void didUpdateWidget(PromoBannerCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.banners == widget.banners) return;
    if (_index >= widget.banners.length) {
      _index = 0;
      if (_controller.hasClients) {
        _controller.jumpToPage(0);
      }
    }
    _autoPlay = false;
    _syncAutoPlay();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _syncAutoPlay() {
    final play =
        TickerMode.valuesOf(context).enabled &&
        widget.banners.length > 1 &&
        !_userDragging;
    if (play == _autoPlay) {
      if (play && _timer == null) _armTimer();
      return;
    }
    _autoPlay = play;
    if (play) {
      _armTimer();
    } else {
      _timer?.cancel();
    }
  }

  void _armTimer() {
    _timer?.cancel();
    if (!mounted || !_autoPlay) return;
    _timer = Timer(PromoBannerCarousel.autoPlayInterval, _goNext);
  }

  void _goNext() {
    if (!mounted || !_controller.hasClients || _userDragging) return;
    if (!TickerMode.valuesOf(context).enabled) return;
    final next = (_index + 1) % widget.banners.length;
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _onBannerTap(PromoBanner banner) {
    final onTap = widget.onBannerTap;
    if (onTap == null || !banner.isTappable) return;
    onTap(banner);
  }

  @override
  Widget build(BuildContext context) {
    final banners = widget.banners;
    if (banners.isEmpty) return const SizedBox.shrink();

    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
      child: Column(
        children: [
          SizedBox(
            height: PromoBannerCarousel.height,
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification is ScrollStartNotification &&
                    notification.dragDetails != null) {
                  _userDragging = true;
                  _autoPlay = false;
                  _timer?.cancel();
                } else if (notification is ScrollEndNotification &&
                    _userDragging) {
                  _userDragging = false;
                  _syncAutoPlay();
                }
                return false;
              },
              child: PageView.builder(
                controller: _controller,
                itemCount: banners.length,
                onPageChanged: (index) {
                  setState(() => _index = index);
                  if (!_userDragging) _armTimer();
                },
                itemBuilder: (context, index) {
                  final banner = banners[index];
                  return _PromoBannerSlide(
                    banner: banner,
                    onTap: () => _onBannerTap(banner),
                  );
                },
              ),
            ),
          ),
          if (banners.length > 1) ...[
            const SizedBox(height: AppSpacing.stackSm),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < banners.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: i == _index ? 16 : 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      borderRadius: AppRadii.borderFull,
                      color: i == _index
                          ? colors.primary
                          : colors.outlineVariant,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PromoBannerSlide extends StatelessWidget {
  const _PromoBannerSlide({required this.banner, required this.onTap});

  final PromoBanner banner;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final subtitle = banner.subtitle;

    return Material(
      color: colors.surfaceContainer,
      borderRadius: AppRadii.borderLg,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: banner.isTappable ? onTap : null,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (banner.imageUrl.isEmpty)
              ColoredBox(
                color: colors.surfaceContainer,
                child: Icon(
                  Icons.image_outlined,
                  size: 48,
                  color: colors.onSurfaceVariant,
                ),
              )
            else
              Image.network(
                banner.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => ColoredBox(
                  color: colors.surfaceContainer,
                  child: Icon(
                    Icons.image_outlined,
                    size: 48,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colors.primary.withValues(alpha: 0.6),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.stackLg,
                vertical: AppSpacing.stackMd,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    banner.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null && subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  if (banner.isTappable) ...[
                    const SizedBox(height: AppSpacing.stackSm),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.onPrimary,
                        borderRadius: AppRadii.borderFull,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.stackMd,
                          vertical: 6,
                        ),
                        child: Text(
                          'Shop Now',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder matching [PromoBannerCarousel.height].
class PromoBannerSkeleton extends StatelessWidget {
  const PromoBannerSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = theme.colorScheme.surfaceContainerHighest;
    final highlight = theme.colorScheme.surfaceContainerLowest;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
      child: Shimmer.fromColors(
        baseColor: base,
        highlightColor: highlight,
        child: Container(
          height: PromoBannerCarousel.height,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: AppRadii.borderLg,
          ),
        ),
      ),
    );
  }
}
