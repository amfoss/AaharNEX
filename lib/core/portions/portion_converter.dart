import '../models/food.dart';
import '../models/meal_item.dart';
import '../models/serving_weight.dart';

/// In-memory mappings for a catalogue and one user's private serving weights.
final class PortionConverter {
  final _documented = <(String, ServingUnit), ServingWeight>{};
  final _personal = <(String, ServingUnit), ServingWeight>{};

  void setWeight(ServingWeight weight) {
    final weights = weight.origin == PortionOrigin.personalized
        ? _personal
        : _documented;
    weights[(weight.foodId, weight.unit)] = weight;
  }

  /// Looks up the active serving weight (personal override first) for [unit].
  ServingWeight? weightFor(String foodId, ServingUnit unit) {
    final key = (foodId, unit);
    return _personal[key] ?? _documented[key];
  }

  /// Returns null when the caller must ask for grams or a food-specific weight.
  MealItem? resolve({
    required Food food,
    required double quantity,
    required ServingUnit unit,
    bool measured = false,
  }) {
    if (unit == ServingUnit.gram) {
      return MealItem(food: food, consumedGrams: quantity, measured: measured);
    }
    if (measured) {
      throw ArgumentError(
        'Use direct grams for an explicitly weighed portion.',
      );
    }
    if (!quantity.isFinite || quantity <= 0) {
      throw ArgumentError.value(
        quantity,
        'quantity',
        'Must be finite and positive',
      );
    }
    final key = (food.id, unit);
    final weight = _personal[key] ?? _documented[key];
    if (weight == null) return null;
    return MealItem.fromServing(food: food, quantity: quantity, weight: weight);
  }
}
