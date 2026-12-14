import 'meal_item.dart';

/// A confirmed meal containing at least one portion.
final class Meal {
  Meal({required this.eatenAt, required List<MealItem> items})
    : items = List.unmodifiable(items) {
    if (this.items.isEmpty) {
      throw ArgumentError.value(
        items,
        'items',
        'A meal needs at least one item',
      );
    }
  }

  final DateTime eatenAt;
  final List<MealItem> items;
}
