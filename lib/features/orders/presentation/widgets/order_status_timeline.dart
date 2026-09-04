import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';
import '../../domain/entities/order.dart';

/// Horizontal fulfillment stepper: Placed → Confirmed → Shipped → Delivered (8.4).
///
/// The current step uses a subtle brand-color ring pulse.
class OrderStatusTimeline extends StatelessWidget {
  const OrderStatusTimeline({super.key, required this.status});

  final OrderStatus status;

  static const _steps = <(String, IconData)>[
    ('Placed', Icons.assignment_outlined),
    ('Confirmed', Icons.check_circle_outline),
    ('Shipped', Icons.local_shipping_outlined),
    ('Delivered', Icons.inventory_2_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // unknown → all steps upcoming (index past none of the four statuses).
    final currentIndex =
        status == OrderStatus.unknown ? -1 : status.index;
    final last = _steps.length - 1;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _steps.length; i++)
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 40,
                  child: Row(
                    children: [
                      Expanded(
                        child: i == 0
                            ? const SizedBox.shrink()
                            : _Connector(
                                completed: currentIndex >= i,
                                colors: colors,
                              ),
                      ),
                      _StepIcon(
                        icon: _steps[i].$2,
                        phase: _phaseFor(i, currentIndex),
                        colors: colors,
                      ),
                      Expanded(
                        child: i == last
                            ? const SizedBox.shrink()
                            : _Connector(
                                completed: currentIndex > i,
                                colors: colors,
                              ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.stackSm),
                Text(
                  _steps[i].$1,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: switch (_phaseFor(i, currentIndex)) {
                      _StepPhase.completed || _StepPhase.current =>
                        colors.onSurface,
                      _StepPhase.upcoming => colors.onSurfaceVariant,
                    },
                    fontWeight: _phaseFor(i, currentIndex) == _StepPhase.current
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  static _StepPhase _phaseFor(int stepIndex, int currentIndex) {
    if (stepIndex < currentIndex) return _StepPhase.completed;
    if (stepIndex == currentIndex) return _StepPhase.current;
    return _StepPhase.upcoming;
  }
}

enum _StepPhase { completed, current, upcoming }

class _StepIcon extends StatelessWidget {
  const _StepIcon({
    required this.icon,
    required this.phase,
    required this.colors,
  });

  final IconData icon;
  final _StepPhase phase;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    const size = 36.0;
    final (bg, fg, border) = switch (phase) {
      _StepPhase.completed => (
        const Color(0xFF15803D),
        Colors.white,
        const Color(0xFF15803D),
      ),
      _StepPhase.current => (
        colors.primary.withValues(alpha: 0.12),
        colors.primary,
        colors.primary,
      ),
      _StepPhase.upcoming => (
        colors.surfaceContainerHighest,
        colors.onSurfaceVariant,
        colors.outlineVariant,
      ),
    };

    final circle = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: Border.all(
          color: border,
          width: phase == _StepPhase.current ? 2 : 1,
        ),
      ),
      child: Icon(
        phase == _StepPhase.completed ? Icons.check : icon,
        size: 18,
        color: fg,
      ),
    );

    if (phase != _StepPhase.current) return circle;

    return _PulsingRing(
      color: colors.primary,
      child: circle,
    );
  }
}

/// Soft expanding ring behind the current step (8.4).
class _PulsingRing extends StatefulWidget {
  const _PulsingRing({required this.color, required this.child});

  final Color color;
  final Widget child;

  @override
  State<_PulsingRing> createState() => _PulsingRingState();
}

class _PulsingRingState extends State<_PulsingRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _scale = Tween<double>(begin: 1, end: 1.22).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _opacity = Tween<double>(begin: 0.35, end: 0.08).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Transform.scale(
              scale: _scale.value,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: widget.color.withValues(alpha: _opacity.value),
                    width: 2,
                  ),
                ),
              ),
            ),
            child!,
          ],
        );
      },
      child: widget.child,
    );
  }
}

class _Connector extends StatelessWidget {
  const _Connector({required this.completed, required this.colors});

  final bool completed;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      color: completed ? const Color(0xFF15803D) : colors.outlineVariant,
    );
  }
}
