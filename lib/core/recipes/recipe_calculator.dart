import '../models/food.dart';
import '../models/nutrition.dart';
import '../models/recipe.dart';
import '../nutrition/nutrition_totals.dart';
import '../nutrition/portion_calculator.dart';

Nutrition nutritionForRecipe(Recipe recipe) => sumNutrition(
  recipe.ingredients.map(
    (ingredient) => scaleNutrition(
      ingredient.food.nutritionPer100g,
      ingredient.grams / 100,
    ),
  ),
);

Nutrition nutritionForCookedPortion(Recipe recipe, double consumedGrams) {
  if (!consumedGrams.isFinite || consumedGrams <= 0) {
    throw ArgumentError.value(
      consumedGrams,
      'consumedGrams',
      'Must be finite and positive',
    );
  }
  return scaleNutrition(
    nutritionForRecipe(recipe),
    consumedGrams / recipe.cookedYieldGrams,
  );
}

/// Gives the composer the cooked recipe on the same 100 g basis as other foods.
Food cookedRecipeFood(Recipe recipe) => Food(
  id: recipe.id,
  name: recipe.name,
  nutritionPer100g: nutritionForCookedPortion(recipe, 100),
);
