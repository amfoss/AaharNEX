import 'package:material_ui/material_ui.dart';

import '../../core/models/nutrition.dart';

class NutrientCards extends StatelessWidget {
  const NutrientCards({super.key, required this.nutrition});

  final Nutrition nutrition;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _NutrientCard(
          label: 'Calories',
          value: nutrition.energyKcal,
          unit: 'kcal',
        ),
        _NutrientCard(label: 'Protein', value: nutrition.proteinG, unit: 'g'),
        _NutrientCard(
          label: 'Carbohydrates',
          value: nutrition.carbohydrateG,
          unit: 'g',
        ),
        _NutrientCard(label: 'Fat', value: nutrition.fatG, unit: 'g'),
      ],
    );
  }
}

class _NutrientCard extends StatelessWidget {
  const _NutrientCard({
    required this.label,
    required this.value,
    required this.unit,
  });

  final String label;
  final double? value;
  final String unit;

  String get displayValue {
    final amount = value;
    if (amount == null) return 'Unknown';
    final rounded = amount.toStringAsFixed(1);
    final number = rounded.endsWith('.0')
        ? rounded.substring(0, rounded.length - 2)
        : rounded;
    return '$number $unit';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 4,
          children: [
            Text(label, style: theme.textTheme.titleMedium),
            Text(displayValue, style: theme.textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}
