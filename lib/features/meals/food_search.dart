import 'package:material_ui/material_ui.dart';

import '../../core/catalogue/food_search.dart';
import '../../core/models/food.dart';

class FoodSearch extends StatefulWidget {
  const FoodSearch({super.key, required this.foods});

  final List<Food> foods;

  @override
  State<FoodSearch> createState() => _FoodSearchState();
}

class _FoodSearchState extends State<FoodSearch> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final matches = searchFoods(widget.foods, query);
    return Scaffold(
      appBar: AppBar(title: const Text('Select a sample food')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: const InputDecoration(labelText: 'Search foods'),
                onChanged: (value) => setState(() => query = value),
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  if (matches.isEmpty)
                    const ListTile(title: Text('No matching foods')),
                  for (final food in matches)
                    ListTile(
                      title: Text(food.name),
                      onTap: () => Navigator.pop<Food>(context, food),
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
