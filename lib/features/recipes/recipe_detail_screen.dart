import 'package:material_ui/material_ui.dart';

import '../../core/models/food.dart';
import '../../core/models/nutrition.dart';
import '../../core/models/recipe.dart';
import '../../core/nutrition/portion_calculator.dart';
import '../../core/recipes/recipe_calculator.dart';
import '../dashboard/nutrient_cards.dart';

/// Inspects a recipe's ingredients, cooking yield, and consumed portion math.
class RecipeDetailScreen extends StatefulWidget {
  const RecipeDetailScreen({
    super.key,
    required this.recipe,
    this.allowSelectPortion = false,
  });

  final Recipe recipe;
  final bool allowSelectPortion;

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  late final TextEditingController _yieldController;
  late final TextEditingController _portionController;

  @override
  void initState() {
    super.initState();
    _yieldController = TextEditingController(
      text: formatGrams(widget.recipe.cookedYieldGrams).replaceFirst(' g', ''),
    );
    _portionController = TextEditingController(text: '150');
  }

  @override
  void dispose() {
    _yieldController.dispose();
    _portionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final recipe = widget.recipe;
    final batchTotal = nutritionForRecipe(recipe);

    final yieldValue = double.tryParse(_yieldController.text.trim());
    String? yieldError;
    Recipe? activeRecipe;
    if (yieldValue == null || !yieldValue.isFinite || yieldValue <= 0) {
      yieldError = 'Enter a finite cooked yield above zero.';
    } else {
      activeRecipe = Recipe(
        id: recipe.id,
        name: recipe.name,
        ingredients: recipe.ingredients,
        cookedYieldGrams: yieldValue,
        preparationNotes: recipe.preparationNotes,
      );
    }

    final portionValue = double.tryParse(_portionController.text.trim());
    String? portionError;
    Nutrition? portionNutrition;
    if (portionValue == null || !portionValue.isFinite || portionValue <= 0) {
      portionError = 'Enter a finite portion weight above zero.';
    } else if (activeRecipe != null) {
      try {
        portionNutrition = nutritionForCookedPortion(
          activeRecipe,
          portionValue,
        );
      } on ArgumentError {
        portionError = 'This portion is too large to calculate.';
      }
    }

    final canUsePortion =
        activeRecipe != null && portionNutrition != null && portionValue != null;

    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Preparation assumptions',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        recipe.preparationNotes,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Ingredients', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              for (final ingredient in recipe.ingredients)
                Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          spacing: 8,
                          children: [
                            Text(
                              ingredient.food.name,
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              formatGrams(ingredient.grams),
                              style: theme.textTheme.labelLarge,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        NutrientInlineSummary(
                          nutrition: scaleNutrition(
                            ingredient.food.nutritionPer100g,
                            ingredient.grams / 100,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Text('Whole batch nutrition', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              NutrientInlineSummary(nutrition: batchTotal),
              const SizedBox(height: 20),
              Text('Test cooked yield & portion', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              TextField(
                controller: _yieldController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Cooked yield weight (g)',
                  errorText: yieldError,
                  errorMaxLines: 2,
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _portionController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Consumed portion (g)',
                  errorText: portionError,
                  errorMaxLines: 2,
                ),
                onChanged: (_) => setState(() {}),
              ),
              if (activeRecipe != null) ...[
                const SizedBox(height: 10),
                Text(
                  'Per 100 g cooked density: '
                  '${formatNutrientAmount(cookedRecipeFood(activeRecipe).nutritionPer100g.energyKcal, 'kcal')}',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
              if (portionNutrition != null) ...[
                const SizedBox(height: 16),
                Text('Portion nutrition', style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                NutrientCards(nutrition: portionNutrition),
              ],
              if (widget.allowSelectPortion) ...[
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: canUsePortion
                      ? () => Navigator.pop<({Food food, double grams})>(
                          context,
                          (
                            food: cookedRecipeFood(activeRecipe!),
                            grams: portionValue,
                          ),
                        )
                      : null,
                  child: const Text('Use this portion'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
