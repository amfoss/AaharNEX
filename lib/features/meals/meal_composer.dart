import 'package:material_ui/material_ui.dart';

import '../../core/fixtures/sample_food.dart';
import '../../core/models/food.dart';
import '../../core/models/meal.dart';
import '../../core/models/meal_item.dart';
import '../../core/models/nutrition.dart';
import '../../core/models/recipe.dart';
import '../../core/models/serving_weight.dart';
import '../../core/nutrition/nutrition_totals.dart';
import '../../core/nutrition/portion_calculator.dart';
import '../../core/portions/portion_converter.dart';
import '../dashboard/nutrient_cards.dart';
import '../recipes/recipe_detail_screen.dart';
import '../shared/portion_input.dart';
import 'food_search.dart';

class MealComposer extends StatefulWidget {
  const MealComposer({
    super.key,
    required this.foods,
    this.converter,
    this.recipes = const {},
    this.initialMeal,
  });

  final List<Food> foods;
  final PortionConverter? converter;
  final Map<String, Recipe> recipes;
  final Meal? initialMeal;

  @override
  State<MealComposer> createState() => _MealComposerState();
}

class _DraftPortion {
  _DraftPortion({
    required this.food,
    required String initialQuantity,
    this.unit = ServingUnit.gram,
    this.measured = false,
  }) : controller = TextEditingController(text: initialQuantity);

  final Food food;
  final TextEditingController controller;
  ServingUnit unit;
  bool measured;

  void dispose() => controller.dispose();
}

class _MealComposerState extends State<MealComposer> {
  final draft = <_DraftPortion>[];
  late final PortionConverter _converter =
      widget.converter ?? createSamplePortionConverter();

  @override
  void initState() {
    super.initState();
    final initial = widget.initialMeal;
    if (initial != null) {
      for (final item in initial.items) {
        final qtyText = formatGrams(item.quantity).replaceFirst(' g', '');
        draft.add(
          _DraftPortion(
            food: item.food,
            initialQuantity: qtyText,
            unit: item.unit,
            measured: item.origin == PortionOrigin.measured,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    for (final portion in draft) {
      portion.dispose();
    }
    super.dispose();
  }

  Future<void> addFood() async {
    final food = await Navigator.of(context).push<Food>(
      MaterialPageRoute(
        builder: (_) => FoodSearch(
          foods: widget.foods,
          recipeIds: widget.recipes.keys.toSet(),
        ),
      ),
    );
    if (mounted && food != null) {
      setState(() {
        draft.add(_DraftPortion(food: food, initialQuantity: '100'));
      });
    }
  }

  Future<void> _inspectRecipe(_DraftPortion portion, Recipe recipe) async {
    final result = await Navigator.of(context).push<({Food food, double grams})>(
      MaterialPageRoute(
        builder: (_) =>
            RecipeDetailScreen(recipe: recipe, allowSelectPortion: true),
      ),
    );
    if (mounted && result != null) {
      setState(() {
        portion.unit = ServingUnit.gram;
        portion.measured = false;
        portion.controller.text = formatGrams(
          result.grams,
        ).replaceFirst(' g', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = <MealItem>[];
    final rows = <Widget>[];

    for (final portion in draft) {
      final resolved = resolvePortionInput(
        food: portion.food,
        converter: _converter,
        quantityText: portion.controller.text,
        unit: portion.unit,
        measured: portion.measured,
      );
      if (resolved.item case final item?) {
        items.add(item);
      }
      final recipe = widget.recipes[portion.food.id];

      rows.add(
        Container(
          key: ObjectKey(portion),
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.colorScheme.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    Text(
                      portion.food.name,
                      style: theme.textTheme.titleMedium,
                    ),
                    if (recipe != null)
                      TextButton(
                        onPressed: () => _inspectRecipe(portion, recipe),
                        child: const Text('Inspect recipe'),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Semantics(
                  container: true,
                  label: portion.food.name,
                  child: PortionInput(
                    food: portion.food,
                    converter: _converter,
                    controller: portion.controller,
                    unit: portion.unit,
                    measured: portion.measured,
                    errorText: resolved.error,
                    resolvedItem: resolved.item,
                    needsWeight: resolved.needsWeight,
                    onUnitChanged: (next) => setState(() {
                      final wasGram = portion.unit == ServingUnit.gram;
                      portion.unit = next;
                      if (next == ServingUnit.gram) {
                        portion.controller.text = '100';
                      } else {
                        portion.measured = false;
                        if (wasGram) portion.controller.text = '1';
                      }
                    }),
                    onMeasuredChanged: (value) =>
                        setState(() => portion.measured = value),
                    onQuantityChanged: (_) => setState(() {}),
                    onPersonalWeightSaved: () => setState(() {}),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => setState(() {
                      draft.remove(portion);
                      portion.dispose();
                    }),
                    child: const Text('Remove'),
                  ),
                ),
                if (resolved.nutrition case final nutrition?)
                  NutrientCards(nutrition: nutrition),
              ],
            ),
          ),
        ),
      );
    }

    final canConfirm = items.isNotEmpty && items.length == draft.length;
    Nutrition? mealTotal;
    if (items.isNotEmpty) {
      mealTotal = sumNutrition(items.map(nutritionForPortion));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialMeal == null ? 'Compose meal' : 'Edit meal'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (draft.isEmpty)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: theme.colorScheme.outlineVariant,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          'Add foods to compose your meal and preview portion nutrition.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  ...rows,
                  if (mealTotal != null)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: theme.colorScheme.outlineVariant,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              spacing: 8,
                              children: [
                                Text(
                                  'Meal total (${items.length} ${items.length == 1 ? 'item' : 'items'})',
                                  style: theme.textTheme.titleMedium,
                                ),
                                if (mealTotal.isIncomplete)
                                  Text(
                                    'Summary incomplete',
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: theme.colorScheme.error,
                                        ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            NutrientInlineSummary(nutrition: mealTotal),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  OutlinedButton.icon(
                    onPressed: addFood,
                    icon: const Icon(Icons.add),
                    label: const Text('Add food'),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: canConfirm
                        ? () => Navigator.pop<Meal>(
                            context,
                            Meal(
                              eatenAt:
                                  widget.initialMeal?.eatenAt ?? DateTime.now(),
                              items: items,
                            ),
                          )
                        : null,
                    child: const Text('Confirm meal'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
