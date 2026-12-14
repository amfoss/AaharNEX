import 'package:material_ui/material_ui.dart';

import '../../core/models/food.dart';
import '../../core/models/meal.dart';
import '../../core/models/meal_item.dart';
import '../../core/models/nutrition.dart';
import '../../core/nutrition/portion_calculator.dart';
import '../dashboard/nutrient_cards.dart';
import 'food_search.dart';

class MealComposer extends StatefulWidget {
  const MealComposer({super.key, required this.foods});

  final List<Food> foods;

  @override
  State<MealComposer> createState() => _MealComposerState();
}

class _DraftPortion {
  _DraftPortion(this.food);

  final Food food;
  String grams = '100';
}

class _MealComposerState extends State<MealComposer> {
  final draft = <_DraftPortion>[];

  Future<void> addFood() async {
    final food = await Navigator.of(context).push<Food>(
      MaterialPageRoute(builder: (_) => FoodSearch(foods: widget.foods)),
    );
    if (mounted && food != null) setState(() => draft.add(_DraftPortion(food)));
  }

  @override
  Widget build(BuildContext context) {
    final items = <MealItem>[];
    final rows = <Widget>[];
    for (final portion in draft) {
      Nutrition? nutrition;
      String? error;
      try {
        final preview = previewPortion(portion.food, portion.grams);
        items.add(preview.item);
        nutrition = preview.nutrition;
      } on FormatException catch (exception) {
        error = exception.message;
      }

      rows.add(
        Column(
          key: ObjectKey(portion),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              portion.food.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Semantics(
              container: true,
              label: portion.food.name,
              child: TextFormField(
                initialValue: portion.grams,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Portion weight (g)',
                  errorText: error,
                  errorMaxLines: 3,
                ),
                onChanged: (text) => setState(() => portion.grams = text),
              ),
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: () => setState(() => draft.remove(portion)),
                child: const Text('Remove'),
              ),
            ),
            if (nutrition != null) NutrientCards(nutrition: nutrition),
            const Divider(),
          ],
        ),
      );
    }
    final canConfirm = items.isNotEmpty && items.length == draft.length;
    return Scaffold(
      appBar: AppBar(title: const Text('Compose meal')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ...rows,
            OutlinedButton(onPressed: addFood, child: const Text('Add food')),
            FilledButton(
              onPressed: canConfirm
                  ? () => Navigator.pop<Meal>(
                      context,
                      Meal(eatenAt: DateTime.now(), items: items),
                    )
                  : null,
              child: const Text('Confirm meal'),
            ),
          ],
        ),
      ),
    );
  }
}
