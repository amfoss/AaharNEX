import 'nutrition.dart';

/// One catalogue food in a particular preparation state.
final class Food {
  Food({required this.id, required this.name, required this.nutritionPer100g}) {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must contain a food identifier');
    }
    if (name.trim().isEmpty) {
      throw ArgumentError.value(name, 'name', 'Must contain a food name');
    }
  }

  final String id;
  final String name;
  final Nutrition nutritionPer100g;
}
