import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';
import '../../domain/entities/order.dart';

/// Horizontal fulfillment stepper: Placed → Confirmed → Shipped → Delivered (8.4).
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
    final currentIndex = status.index;
    final last = _steps.length - 1;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _steps.length; i++)
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 36,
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

    return Container(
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
