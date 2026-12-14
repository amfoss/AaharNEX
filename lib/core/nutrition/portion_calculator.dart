import '../models/food.dart';
import '../models/meal_item.dart';
import '../models/nutrition.dart';

/// Scales the known nutrients of a confirmed portion without display rounding.
Nutrition nutritionForPortion(MealItem item) =>
    scaleNutrition(item.food.nutritionPer100g, item.consumedGrams / 100);

/// Scales each known nutrient by the same weight ratio.
Nutrition scaleNutrition(Nutrition nutrition, double factor) {
  if (!factor.isFinite || factor < 0) {
    throw ArgumentError.value(
      factor,
      'factor',
      'Must be finite and nonnegative',
    );
  }
  double? scale(double? value) => value == null ? null : value * factor;

  return Nutrition(
    energyKcal: scale(nutrition.energyKcal),
    proteinG: scale(nutrition.proteinG),
    carbohydrateG: scale(nutrition.carbohydrateG),
    fatG: scale(nutrition.fatG),
  );
}

/// Parses user input for the CLI and dashboard, reporting a displayable error.
Nutrition calculateFromGrams(Food food, String input) =>
    previewPortion(food, input).nutrition;

({MealItem item, Nutrition nutrition}) previewPortion(Food food, String input) {
  final grams = double.tryParse(input.trim());
  if (grams == null || !grams.isFinite || grams <= 0) {
    throw const FormatException('Enter a finite number of grams above zero.');
  }
  final portion = MealItem(food: food, consumedGrams: grams);
  try {
    return (item: portion, nutrition: nutritionForPortion(portion));
  } on ArgumentError {
    // Even a finite weight can overflow when scaled by a nutrient value.
    throw const FormatException('This quantity is too large to calculate.');
  }
}
