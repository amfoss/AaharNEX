import 'package:material_ui/material_ui.dart';

import '../../core/models/food.dart';
import '../../core/models/meal_item.dart';
import '../../core/models/nutrition.dart';
import '../../core/models/serving_weight.dart';
import '../../core/nutrition/portion_calculator.dart';
import '../../core/portions/portion_converter.dart';
import '../dashboard/nutrient_cards.dart';

String servingUnitLabel(ServingUnit unit) => switch (unit) {
  ServingUnit.gram => 'g',
  ServingUnit.piece => 'piece',
  ServingUnit.bowl => 'bowl',
  ServingUnit.cup => 'cup',
  ServingUnit.katori => 'katori',
};

String portionOriginLabel(PortionOrigin origin) => switch (origin) {
  PortionOrigin.unspecified => 'Unspecified',
  PortionOrigin.measured => 'Measured',
  PortionOrigin.estimated => 'Estimated',
  PortionOrigin.personalized => 'Personalized',
};

/// Resolves a text quantity + [ServingUnit] through [PortionConverter].
({MealItem? item, Nutrition? nutrition, String? error, bool needsWeight})
resolvePortionInput({
  required Food food,
  required PortionConverter converter,
  required String quantityText,
  required ServingUnit unit,
  bool measured = false,
}) {
  if (unit == ServingUnit.gram) {
    try {
      final grams = double.tryParse(quantityText.trim());
      if (grams == null || !grams.isFinite || grams <= 0) {
        return (
          item: null,
          nutrition: null,
          error: 'Enter a finite number of grams above zero.',
          needsWeight: false,
        );
      }
      final item = converter.resolve(
        food: food,
        quantity: grams,
        unit: ServingUnit.gram,
        measured: measured,
      )!;
      final nutrition = nutritionForPortion(item);
      return (item: item, nutrition: nutrition, error: null, needsWeight: false);
    } on ArgumentError {
      return (
        item: null,
        nutrition: null,
        error: 'This quantity is too large to calculate.',
        needsWeight: false,
      );
    }
  }

  final qty = double.tryParse(quantityText.trim());
  if (qty == null || !qty.isFinite || qty <= 0) {
    return (
      item: null,
      nutrition: null,
      error: 'Enter a finite quantity above zero.',
      needsWeight: false,
    );
  }
  try {
    final item = converter.resolve(food: food, quantity: qty, unit: unit);
    if (item == null) {
      return (item: null, nutrition: null, error: null, needsWeight: true);
    }
    final nutrition = nutritionForPortion(item);
    return (item: item, nutrition: nutrition, error: null, needsWeight: false);
  } on ArgumentError {
    return (
      item: null,
      nutrition: null,
      error: 'This quantity is too large to calculate.',
      needsWeight: false,
    );
  }
}

/// Reusable unit selector, quantity field, and personal-weight prompt.
class PortionInput extends StatefulWidget {
  const PortionInput({
    super.key,
    required this.food,
    required this.converter,
    required this.controller,
    required this.unit,
    required this.measured,
    required this.onUnitChanged,
    required this.onMeasuredChanged,
    required this.onQuantityChanged,
    required this.onPersonalWeightSaved,
    this.errorText,
    this.resolvedItem,
    this.needsWeight = false,
  });

  final Food food;
  final PortionConverter converter;
  final TextEditingController controller;
  final ServingUnit unit;
  final bool measured;
  final ValueChanged<ServingUnit> onUnitChanged;
  final ValueChanged<bool> onMeasuredChanged;
  final ValueChanged<String> onQuantityChanged;
  final VoidCallback onPersonalWeightSaved;
  final String? errorText;
  final MealItem? resolvedItem;
  final bool needsWeight;

  @override
  State<PortionInput> createState() => _PortionInputState();
}

class _PortionInputState extends State<PortionInput> {
  final _customWeightController = TextEditingController();
  bool _editingWeight = false;
  String? _weightError;

  @override
  void dispose() {
    _customWeightController.dispose();
    super.dispose();
  }

  void _savePersonalWeight() {
    final grams = double.tryParse(_customWeightController.text.trim());
    if (grams == null || !grams.isFinite || grams <= 0) {
      setState(() {
        _weightError = 'Enter a finite gram weight above zero.';
      });
      return;
    }
    widget.converter.setWeight(
      ServingWeight.personal(
        foodId: widget.food.id,
        unit: widget.unit,
        gramsPerUnit: grams,
      ),
    );
    setState(() {
      _editingWeight = false;
      _weightError = null;
      _customWeightController.clear();
    });
    widget.onPersonalWeightSaved();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unit = widget.unit;
    final activeWeight = unit == ServingUnit.gram
        ? null
        : widget.converter.weightFor(widget.food.id, unit);
    final showWeightEditor =
        unit != ServingUnit.gram && (widget.needsWeight || _editingWeight);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final candidateUnit in ServingUnit.values)
              ChoiceChip(
                label: Text(servingUnitLabel(candidateUnit)),
                selected: candidateUnit == unit,
                onSelected: (selected) {
                  if (selected && candidateUnit != unit) {
                    setState(() {
                      _editingWeight = false;
                      _weightError = null;
                      _customWeightController.clear();
                    });
                    widget.onUnitChanged(candidateUnit);
                  }
                },
              ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: widget.controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: unit == ServingUnit.gram
                ? 'Portion weight (g)'
                : 'Quantity (${servingUnitLabel(unit)})',
            errorText: widget.errorText,
            errorMaxLines: 3,
          ),
          onChanged: widget.onQuantityChanged,
        ),
        if (unit == ServingUnit.gram) ...[
          const SizedBox(height: 6),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilterChip(
              label: const Text('Measured on scale'),
              selected: widget.measured,
              onSelected: widget.onMeasuredChanged,
            ),
          ),
        ],
        if (activeWeight != null && !_editingWeight) ...[
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              Text(
                '1 ${servingUnitLabel(unit)} = ${formatGrams(activeWeight.gramsPerUnit)}'
                '${activeWeight.source != null ? ' · ${activeWeight.source}' : ''}',
                style: theme.textTheme.bodySmall,
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _editingWeight = true;
                    _customWeightController.text = formatGrams(
                      activeWeight.gramsPerUnit,
                    ).replaceFirst(' g', '');
                    _weightError = null;
                  });
                },
                child: Text('Customize ${servingUnitLabel(unit)}'),
              ),
            ],
          ),
        ],
        if (showWeightEditor) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.needsWeight
                      ? 'No standard weight for ${servingUnitLabel(unit)} on this food. Enter your grams per ${servingUnitLabel(unit)}:'
                      : 'Set personal grams per ${servingUnitLabel(unit)}:',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _customWeightController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Grams per ${servingUnitLabel(unit)}',
                    errorText: _weightError,
                    errorMaxLines: 2,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    FilledButton.tonal(
                      onPressed: _savePersonalWeight,
                      child: const Text('Save personal weight'),
                    ),
                    if (_editingWeight)
                      TextButton(
                        onPressed: () => setState(() {
                          _editingWeight = false;
                          _weightError = null;
                        }),
                        child: const Text('Cancel'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
        if (widget.resolvedItem case final item?) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Chip(
                label: Text(portionOriginLabel(item.origin)),
                visualDensity: VisualDensity.compact,
              ),
              Text(
                'Resolved: ${formatGrams(item.consumedGrams)}',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ],
    );
  }
}
