import 'package:material_ui/material_ui.dart';

import '../../core/fixtures/sample_food.dart';
import '../../core/models/meal.dart';
import '../../core/models/nutrition.dart';
import '../../core/models/serving_weight.dart';
import '../../core/nutrition/nutrition_totals.dart';
import '../../core/recipes/recipe_calculator.dart';
import '../../core/theme/app_spacing.dart';
import '../meals/food_search.dart';
import '../meals/meal_composer.dart';
import '../recipes/recipe_detail_screen.dart';
import '../shared/portion_input.dart';
import '../shared/widgets/aahar_app_header.dart';
import '../shared/widgets/aahar_bottom_nav.dart';
import '../shared/widgets/daily_energy_card.dart';
import '../shared/widgets/meal_photo_card.dart';
import 'nutrient_cards.dart';
import 'portion_calculator_section.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.summary,
    this.onToggleTheme,
  });

  final Nutrition summary;
  final VoidCallback? onToggleTheme;

  @override
  State<DashboardScreen> createState() => _DashboardState();
}

class _DashboardState extends State<DashboardScreen> {
  final List<Meal> meals = [];
  bool _hasLoggedSessionMeals = false;
  late final _converter = createSamplePortionConverter();
  late final _recipeMap = {
    for (final recipe in sampleRecipes) recipe.id: recipe,
  };

  Future<void> composeMeal({int? editIndex}) async {
    final existing = editIndex == null ? null : meals[editIndex];
    final meal = await Navigator.of(context).push<Meal>(
      MaterialPageRoute(
        builder: (_) => MealComposer(
          foods: sampleFoods,
          converter: _converter,
          recipes: _recipeMap,
          initialMeal: existing,
        ),
      ),
    );
    if (!mounted || meal == null) return;
    setState(() {
      _hasLoggedSessionMeals = true;
      if (editIndex != null) {
        meals[editIndex] = meal;
      } else {
        meals.add(meal);
      }
    });
  }

  String _formatItemPortion(Meal meal, int itemIndex) {
    final item = meal.items[itemIndex];
    if (item.unit == ServingUnit.gram) {
      return '${item.food.name} · ${formatGrams(item.consumedGrams)}';
    }
    final qty = formatGrams(item.quantity).replaceFirst(' g', '');
    return '${item.food.name} · $qty ${servingUnitLabel(item.unit)} (${formatGrams(item.consumedGrams)})';
  }

  String _formatTime(DateTime time) {
    final hh = time.hour.toString().padLeft(2, '0');
    final mm = time.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  void _handleNavTab(AaharNavTab tab) {
    if (tab == AaharNavTab.home) return;
    if (tab == AaharNavTab.foods) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => FoodSearch(
            foods: sampleFoods,
            recipeIds: _recipeMap.keys.toSet(),
          ),
        ),
      );
      return;
    }
    final label = tab == AaharNavTab.diary ? 'Diary' : 'Settings';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label is under development — coming soon')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final showingSample = !_hasLoggedSessionMeals && meals.isEmpty;
    final activeSummary = showingSample
        ? widget.summary
        : nutritionForDay(meals);
    final statusLabel = showingSample
        ? 'Sample data'
        : '${meals.length} ${meals.length == 1 ? 'meal' : 'meals'} logged';

    return Scaffold(
      appBar: AaharAppHeader(
        onToggleTheme: widget.onToggleTheme ?? () {},
      ),
      bottomNavigationBar: AaharBottomNav(
        activeTab: AaharNavTab.home,
        onSelectTab: _handleNavTab,
        onAddMeal: () => composeMeal(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenHorizontal,
            AppSpacing.md,
            AppSpacing.screenHorizontal,
            AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DailyEnergyCard(
                nutrition: activeSummary,
                statusLabel: statusLabel,
              ),
              const SizedBox(height: AppSpacing.lg),
              FilledButton.icon(
                onPressed: () => composeMeal(),
                icon: const Icon(Icons.add_circle_outline),
                label: const Text('Log meal'),
              ),
              const SizedBox(height: AppSpacing.sectionGap),
              Text("Today's meals", style: theme.textTheme.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              if (meals.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.cardPadding),
                    child: Text(
                      'No meals logged in this session yet. Tap "Log meal" or + below to compose a meal.',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                )
              else
                for (var index = meals.length - 1; index >= 0; index--)
                  MealPhotoCard(
                    title: 'Meal ${index + 1}',
                    timeLabel: _formatTime(meals[index].eatenAt),
                    itemsSummary: [
                      for (var i = 0; i < meals[index].items.length; i++)
                        _formatItemPortion(meals[index], i),
                    ].join(' · '),
                    nutrition: nutritionForMeal(meals[index]),
                    onEdit: () => composeMeal(editIndex: index),
                    onDelete: () => setState(() => meals.removeAt(index)),
                  ),
              const SizedBox(height: AppSpacing.lg),
              PortionCalculatorSection(
                food: sampleGrain,
                converter: _converter,
              ),
              const SizedBox(height: AppSpacing.lg),
              _RecipeOverviewCard(
                onInspect: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => RecipeDetailScreen(recipe: sampleRecipe),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SessionMealCard extends StatelessWidget {
  const _SessionMealCard({
    required this.meal,
    required this.timeLabel,
    required this.itemFormatter,
    required this.onEdit,
    required this.onDelete,
  });

  final Meal meal;
  final String timeLabel;
  final String Function(int itemIndex) itemFormatter;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mealNutrition = nutritionForMeal(meal);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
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
                  'Meal · $timeLabel',
                  style: theme.textTheme.titleMedium,
                ),
                Wrap(
                  spacing: 4,
                  children: [
                    IconButton(
                      tooltip: 'Edit meal',
                      onPressed: onEdit,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton(
                      tooltip: 'Delete meal',
                      onPressed: onDelete,
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                ),
              ],
            ),
            NutrientInlineSummary(nutrition: mealNutrition),
            const SizedBox(height: 8),
            for (var i = 0; i < meal.items.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(itemFormatter(i)),
                    Text(
                      portionOriginLabel(meal.items[i].origin),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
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

class _RecipeOverviewCard extends StatelessWidget {
  const _RecipeOverviewCard({required this.onInspect});

  final VoidCallback onInspect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final batch = nutritionForRecipe(sampleRecipe);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Recipes (synthetic)', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text(sampleRecipe.name, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Cooked yield: ${formatGrams(sampleRecipe.cookedYieldGrams)} · ${sampleRecipe.ingredients.length} ingredients',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            NutrientInlineSummary(nutrition: batch),
            const SizedBox(height: 10),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton(
                onPressed: onInspect,
                child: const Text('Inspect recipe'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
