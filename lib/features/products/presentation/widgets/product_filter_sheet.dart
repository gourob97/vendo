import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/product_filter.dart';

/// Price filter sheet (5.3–5.4). Optional category chips if [categories] is
/// passed (unused on Search — chips under the bar own 5.2). Returns the
/// applied [ProductFilter], or null if dismissed. Clear all removes price
/// bounds and keeps [selected.categoryId].
Future<ProductFilter?> showProductFilterSheet(
  BuildContext context, {
  required ProductFilter selected,
  List<Category> categories = const [],
}) {
  return showModalBottomSheet<ProductFilter>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.lg)),
    ),
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
      ),
      child: ProductFilterSheet(selected: selected, categories: categories),
    ),
  );
}

class ProductFilterSheet extends StatefulWidget {
  const ProductFilterSheet({
    super.key,
    required this.selected,
    this.categories = const [],
  });

  final ProductFilter selected;
  final List<Category> categories;

  @override
  State<ProductFilterSheet> createState() => _ProductFilterSheetState();
}

class _ProductFilterSheetState extends State<ProductFilterSheet> {
  late String? _categoryId;
  late RangeValues _range;
  late final TextEditingController _minController;
  late final TextEditingController _maxController;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.selected.hasCategory
        ? widget.selected.categoryId
        : null;
    final min = widget.selected.minDollarsOrDefault.toDouble();
    final max = widget.selected.maxDollarsOrDefault.toDouble();
    _range = RangeValues(min, max);
    _minController = TextEditingController(text: '${min.toInt()}');
    _maxController = TextEditingController(text: '${max.toInt()}');
  }

  @override
  void dispose() {
    _minController.dispose();
    _maxController.dispose();
    super.dispose();
  }

  ProductFilter _draft() {
    return ProductFilter.applied(
      categoryId: _categoryId,
      minDollars: _range.start.round(),
      maxDollars: _range.end.round(),
    );
  }

  void _setRange(RangeValues next) {
    setState(() {
      _range = RangeValues(
        next.start.clamp(
          ProductFilter.minDollars.toDouble(),
          ProductFilter.maxDollars.toDouble(),
        ),
        next.end.clamp(
          ProductFilter.minDollars.toDouble(),
          ProductFilter.maxDollars.toDouble(),
        ),
      );
      _minController.text = '${_range.start.round()}';
      _maxController.text = '${_range.end.round()}';
    });
  }

  void _commitFields() {
    final min =
        int.tryParse(_minController.text.trim()) ?? ProductFilter.minDollars;
    final max =
        int.tryParse(_maxController.text.trim()) ?? ProductFilter.maxDollars;
    final lo = min <= max ? min : max;
    final hi = min <= max ? max : min;
    _setRange(RangeValues(lo.toDouble(), hi.toDouble()));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hasCategories = widget.categories.isNotEmpty;

    final maxHeight =
        MediaQuery.sizeOf(context).height *
        (MediaQuery.viewInsetsOf(context).bottom > 0 ? 0.5 : 0.75);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.stackSm),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.stackSm),
              Container(
                width: 32,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.onSurfaceVariant.withValues(alpha: 0.4),
                  borderRadius: AppRadii.borderFull,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.marginMobile,
                  AppSpacing.stackMd,
                  AppSpacing.marginMobile,
                  AppSpacing.stackSm,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Filters', style: theme.textTheme.titleMedium),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: AppSpacing.stackMd),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (hasCategories) ...[
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.marginMobile,
                            AppSpacing.stackSm,
                            AppSpacing.marginMobile,
                            AppSpacing.stackSm,
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Category',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.marginMobile,
                          ),
                          child: Wrap(
                            spacing: AppSpacing.stackSm,
                            runSpacing: AppSpacing.stackSm,
                            children: [
                              ChoiceChip(
                                label: const Text('All'),
                                selected: _categoryId == null,
                                onSelected: (_) =>
                                    setState(() => _categoryId = null),
                              ),
                              for (final category in widget.categories)
                                ChoiceChip(
                                  label: Text(category.name),
                                  selected: _categoryId == category.id,
                                  onSelected: (_) =>
                                      setState(() => _categoryId = category.id),
                                ),
                            ],
                          ),
                        ),
                      ],
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.marginMobile,
                          AppSpacing.stackLg,
                          AppSpacing.marginMobile,
                          AppSpacing.stackSm,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Price Range',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                            Text(
                              '\$${_range.start.round()} — \$${_range.end.round()}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.marginMobile,
                        ),
                        child: RangeSlider(
                          values: _range,
                          min: ProductFilter.minDollars.toDouble(),
                          max: ProductFilter.maxDollars.toDouble(),
                          divisions:
                              ProductFilter.maxDollars -
                              ProductFilter.minDollars,
                          labels: RangeLabels(
                            '\$${_range.start.round()}',
                            '\$${_range.end.round()}',
                          ),
                          onChanged: _setRange,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.marginMobile,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _PriceField(
                                label: 'Min Price',
                                controller: _minController,
                                onSubmitted: (_) => _commitFields(),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.gutterMobile),
                            Expanded(
                              child: _PriceField(
                                label: 'Max Price',
                                controller: _maxController,
                                onSubmitted: (_) => _commitFields(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.marginMobile,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: AppTextActionButton(
                        label: 'Clear all',
                        onPressed: () => Navigator.of(
                          context,
                        ).pop(widget.selected.withoutPrice()),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterMobile),
                    Expanded(
                      flex: 2,
                      child: AppPrimaryButton(
                        label: 'Apply',
                        onPressed: () {
                          _commitFields();
                          Navigator.of(context).pop(_draft());
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PriceField extends StatelessWidget {
  const _PriceField({
    required this.label,
    required this.controller,
    required this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      textInputAction: TextInputAction.done,
      onSubmitted: onSubmitted,
      onEditingComplete: () => onSubmitted(controller.text),
      decoration: InputDecoration(
        labelText: label,
        prefixText: '\$',
        labelStyle: theme.textTheme.labelSmall,
      ),
    );
  }
}
