import '../models/food.dart';

/// Matches food names in catalogue order. An empty query lists all foods.
Iterable<Food> searchFoods(Iterable<Food> foods, String query) {
  final term = query.trim().toLowerCase();
  return foods.where((food) => food.name.toLowerCase().contains(term));
}
