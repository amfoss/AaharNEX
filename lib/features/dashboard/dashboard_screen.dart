import 'package:material_ui/material_ui.dart';

import '../../core/fixtures/sample_food.dart';
import '../../core/models/meal.dart';
import '../../core/models/nutrition.dart';
import '../meals/meal_composer.dart';
import 'nutrient_cards.dart';
import 'portion_calculator_section.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.summary});

  final Nutrition summary;

  @override
  State<DashboardScreen> createState() => _DashboardState();
}

class _DashboardState extends State<DashboardScreen> {
  Meal? lastMeal;

  Future<void> composeMeal() async {
    final meal = await Navigator.of(context).push<Meal>(
      MaterialPageRoute(builder: (_) => MealComposer(foods: sampleFoods)),
    );
    if (mounted && meal != null) setState(() => lastMeal = meal);
  }

  @override
  Widget build(BuildContext context) {
    final summary = widget.summary;
    final theme = Theme.of(context);
    final incomplete = [
      summary.energyKcal,
      summary.proteinG,
      summary.carbohydrateG,
      summary.fatG,
    ].contains(null);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AaharNEX'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FilledButton(
                onPressed: composeMeal,
                child: const Text('Compose meal'),
              ),
              if (lastMeal case final meal?) ...[
                Text(
                  'Last confirmed meal (this session)',
                  style: theme.textTheme.titleLarge,
                ),
                for (final item in meal.items)
                  Text(
                    '${item.food.name} · ${item.consumedGrams.toString().replaceFirst(RegExp(r"\.0$"), "")} g',
                  ),
              ],
              const SizedBox(height: 16),
              Text('Daily summary', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text('Sample data', style: theme.textTheme.labelLarge),
              if (incomplete)
                Text('Summary incomplete', style: theme.textTheme.bodyMedium),
              const SizedBox(height: 20),
              NutrientCards(nutrition: summary),
              const SizedBox(height: 20),
              PortionCalculatorSection(food: sampleGrain),
            ],
          ),
        ),
      ),
    );
  }
}
