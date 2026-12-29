import 'package:material_ui/material_ui.dart';

import '../../core/catalogue/food_search.dart';
import '../../core/models/food.dart';
import '../dashboard/nutrient_cards.dart';
import '../shared/widgets/food_image.dart';

class FoodSearch extends StatefulWidget {
  const FoodSearch({
    super.key,
    required this.foods,
    this.recipeIds = const {},
  });

  final List<Food> foods;
  final Set<String> recipeIds;

  @override
  State<FoodSearch> createState() => _FoodSearchState();
}

class _FoodSearchState extends State<FoodSearch> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final matches = searchFoods(widget.foods, query);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Select a sample food')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'Search foods',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (value) => setState(() => query = value),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  if (matches.isEmpty)
                    const ListTile(title: Text('No matching foods')),
                  for (final food in matches)
                    Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: const FoodImage(width: 48, height: 48),
                        title: Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(food.name, style: theme.textTheme.titleMedium),
                            if (widget.recipeIds.contains(food.id))
                              Chip(
                                label: const Text('Recipe'),
                                visualDensity: VisualDensity.compact,
                              ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Per 100 g',
                                style: theme.textTheme.labelSmall,
                              ),
                              const SizedBox(height: 4),
                              NutrientInlineSummary(
                                nutrition: food.nutritionPer100g,
                              ),
                            ],
                          ),
                        ),
                        onTap: () => Navigator.pop<Food>(context, food),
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
