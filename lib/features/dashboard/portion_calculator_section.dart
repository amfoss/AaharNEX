import 'package:material_ui/material_ui.dart';

import '../../core/fixtures/sample_food.dart';
import '../../core/models/food.dart';
import '../../core/models/serving_weight.dart';
import '../../core/portions/portion_converter.dart';
import '../shared/portion_input.dart';
import 'nutrient_cards.dart';

class PortionCalculatorSection extends StatefulWidget {
  const PortionCalculatorSection({
    super.key,
    required this.food,
    this.converter,
  });

  final Food food;
  final PortionConverter? converter;

  @override
  State<PortionCalculatorSection> createState() => _PortionState();
}

class _PortionState extends State<PortionCalculatorSection> {
  static const initialGrams = '100';
  final controller = TextEditingController(text: initialGrams);
  late final PortionConverter _converter =
      widget.converter ?? createSamplePortionConverter();
  ServingUnit _unit = ServingUnit.gram;
  bool _measured = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _onUnitChanged(ServingUnit next) {
    setState(() {
      final wasGram = _unit == ServingUnit.gram;
      _unit = next;
      if (next == ServingUnit.gram) {
        controller.text = initialGrams;
      } else {
        _measured = false;
        if (wasGram) controller.text = '1';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resolved = resolvePortionInput(
      food: widget.food,
      converter: _converter,
      quantityText: controller.text,
      unit: _unit,
      measured: _measured,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Portion calculator', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(widget.food.name, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
            PortionInput(
              food: widget.food,
              converter: _converter,
              controller: controller,
              unit: _unit,
              measured: _measured,
              errorText: resolved.error,
              resolvedItem: resolved.item,
              needsWeight: resolved.needsWeight,
              onUnitChanged: _onUnitChanged,
              onMeasuredChanged: (value) => setState(() => _measured = value),
              onQuantityChanged: (_) => setState(() {}),
              onPersonalWeightSaved: () => setState(() {}),
            ),
            const SizedBox(height: 4),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: () => setState(() {
                  _unit = ServingUnit.gram;
                  _measured = false;
                  controller.text = initialGrams;
                }),
                child: const Text('Reset to 100 g'),
              ),
            ),
            if (resolved.nutrition case final result?) ...[
              const SizedBox(height: 8),
              Text(
                'Nutrition for this portion',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              NutrientCards(nutrition: result),
            ],
          ],
        ),
      ),
    );
  }
}
