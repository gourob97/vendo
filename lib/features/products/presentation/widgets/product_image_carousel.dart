import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';

/// Full-width swipeable product images with dots (4.1).
class ProductImageCarousel extends StatefulWidget {
  const ProductImageCarousel({super.key, required this.imageUrls});

  final List<String> imageUrls;

  @override
  State<ProductImageCarousel> createState() => _ProductImageCarouselState();
}

class _ProductImageCarouselState extends State<ProductImageCarousel> {
  late final PageController _controller;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final urls = widget.imageUrls;
    final count = urls.isEmpty ? 1 : urls.length;

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: ColoredBox(
            color: colors.surface,
            child: PageView.builder(
              controller: _controller,
              itemCount: count,
              onPageChanged: (index) => setState(() => _index = index),
              itemBuilder: (context, index) {
                if (urls.isEmpty || urls[index].isEmpty) {
                  return ColoredBox(
                    color: colors.surfaceContainer,
                    child: Icon(
                      Icons.image_outlined,
                      size: 64,
                      color: colors.onSurfaceVariant,
                    ),
                  );
                }
                return Image.network(
                  urls[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (context, error, stackTrace) => ColoredBox(
                    color: colors.surfaceContainer,
                    child: Icon(
                      Icons.image_outlined,
                      size: 64,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        if (urls.length > 1) ...[
          const SizedBox(height: AppSpacing.stackSm),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < urls.length; i++)
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i == _index ? colors.primary : colors.outlineVariant,
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
