import 'food.dart';
import 'serving_weight.dart';

/// A confirmed portion with the measurement used when it was logged.
final class MealItem {
  MealItem({
    required this.food,
    required this.consumedGrams,
    bool measured = false,
  }) : quantity = consumedGrams,
       servingWeight = null,
       origin = measured ? PortionOrigin.measured : PortionOrigin.unspecified {
    _validateGrams();
  }

  MealItem.fromServing({
    required this.food,
    required this.quantity,
    required ServingWeight weight,
  }) : servingWeight = weight,
       consumedGrams = quantity * weight.gramsPerUnit,
       origin = weight.origin {
    if (weight.foodId != food.id) {
      throw ArgumentError.value(
        weight.foodId,
        'weight.foodId',
        'Must match the selected food',
      );
    }
    _validateGrams();
  }

  final Food food;
  final double consumedGrams;
  final double quantity;
  final ServingWeight? servingWeight;
  final PortionOrigin origin;
  ServingUnit get unit => servingWeight?.unit ?? ServingUnit.gram;

  void _validateGrams() {
    if (!consumedGrams.isFinite || consumedGrams <= 0) {
      throw ArgumentError.value(
        consumedGrams,
        'consumedGrams',
        'Must be finite and greater than zero',
      );
    }
  }
}
