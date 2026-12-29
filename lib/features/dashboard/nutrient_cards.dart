import 'package:material_ui/material_ui.dart';

import '../../core/models/nutrition.dart';

/// Formats a nutrient value for display, preserving unknown as "Unknown".
String formatNutrientAmount(double? value, String unit) {
  if (value == null) return 'Unknown';
  final rounded = value.toStringAsFixed(1);
  final number = rounded.endsWith('.0')
      ? rounded.substring(0, rounded.length - 2)
      : rounded;
  return '$number $unit';
}

/// Formats a compact gram quantity without trailing ".0".
String formatGrams(double grams) {
  final rounded = grams.toStringAsFixed(1);
  final number = rounded.endsWith('.0')
      ? rounded.substring(0, rounded.length - 2)
      : rounded;
  return '$number g';
}

class NutrientCards extends StatelessWidget {
  const NutrientCards({super.key, required this.nutrition});

  final Nutrition nutrition;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _NutrientCard(
          label: 'Calories',
          value: nutrition.energyKcal,
          unit: 'kcal',
          icon: Icons.local_fire_department_outlined,
          accent: colorScheme.primary,
        ),
        _NutrientCard(
          label: 'Protein',
          value: nutrition.proteinG,
          unit: 'g',
          icon: Icons.fitness_center_outlined,
          accent: colorScheme.secondary,
        ),
        _NutrientCard(
          label: 'Carbohydrates',
          value: nutrition.carbohydrateG,
          unit: 'g',
          icon: Icons.grain_outlined,
          accent: colorScheme.tertiary,
        ),
        _NutrientCard(
          label: 'Fat',
          value: nutrition.fatG,
          unit: 'g',
          icon: Icons.opacity_outlined,
          accent: colorScheme.outline,
        ),
      ],
    );
  }
}

/// Compact inline summary of macros for list tiles and totals bars.
class NutrientInlineSummary extends StatelessWidget {
  const NutrientInlineSummary({super.key, required this.nutrition});

  final Nutrition nutrition;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = [
      ('Cal', formatNutrientAmount(nutrition.energyKcal, 'kcal')),
      ('P', formatNutrientAmount(nutrition.proteinG, 'g')),
      ('C', formatNutrientAmount(nutrition.carbohydrateG, 'g')),
      ('F', formatNutrientAmount(nutrition.fatG, 'g')),
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final (label, value) in items)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$label: $value',
              style: theme.textTheme.labelMedium,
            ),
          ),
      ],
    );
  }
}

class _NutrientCard extends StatelessWidget {
  const _NutrientCard({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.accent,
  });

  final String label;
  final double? value;
  final String unit;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final displayValue = formatNutrientAmount(value, unit);
    final isUnknown = value == null;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 6,
          children: [
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 10,
              children: [
                Icon(icon, size: 20, color: accent),
                Text(label, style: theme.textTheme.titleMedium),
              ],
            ),
            Text(
              displayValue,
              style: theme.textTheme.titleLarge?.copyWith(
                color: isUnknown
                    ? theme.colorScheme.onSurfaceVariant
                    : theme.colorScheme.onSurface,
                fontStyle: isUnknown ? FontStyle.italic : FontStyle.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
