import '../models/food.dart';
import '../models/nutrition.dart';
import '../models/recipe.dart';
import '../models/serving_weight.dart';
import '../portions/portion_converter.dart';
import '../recipes/recipe_calculator.dart';

final sampleFood = Food(
  id: 'fixture-cooked',
  name: 'Synthetic food (cooked)',
  nutritionPer100g: Nutrition(
    energyKcal: 120,
    proteinG: 0,
    carbohydrateG: 15.5,
    fatG: null,
  ),
);

final sampleGrain = Food(
  id: 'fixture-grain',
  name: 'Synthetic grain (cooked)',
  nutritionPer100g: Nutrition(
    energyKcal: 160,
    proteinG: 4,
    carbohydrateG: 32,
    fatG: 2,
  ),
);

// Synthetic demonstration values for the recipe calculation.
final sampleRecipe = Recipe(
  id: 'fixture-cooked-recipe',
  name: 'Synthetic cooked recipe',
  preparationNotes:
      'Synthetic batch with 15 g of oil retained and a final weight of 400 g.',
  cookedYieldGrams: 400,
  ingredients: [
    RecipeIngredient(food: sampleGrain, grams: 300),
    RecipeIngredient(
      food: Food(
        id: 'fixture-oil',
        name: 'Synthetic cooking oil',
        nutritionPer100g: Nutrition(
          energyKcal: 800,
          proteinG: 0,
          carbohydrateG: 0,
          fatG: 90,
        ),
      ),
      grams: 15,
    ),
  ],
);

final sampleFoods = List<Food>.unmodifiable([
  sampleFood,
  sampleGrain,
  Food(
    id: 'fixture-beans',
    name: 'Synthetic beans (boiled)',
    nutritionPer100g: Nutrition(
      energyKcal: 100,
      proteinG: 7,
      carbohydrateG: 14,
      fatG: 2,
    ),
  ),
  cookedRecipeFood(sampleRecipe),
]);

final sampleRecipes = List<Recipe>.unmodifiable([sampleRecipe]);

// Clearly synthetic serving weights for prototype demonstration only.
final sampleServingWeights = List<ServingWeight>.unmodifiable([
  ServingWeight.documented(
    foodId: sampleFood.id,
    unit: ServingUnit.katori,
    gramsPerUnit: 80,
    source: 'Synthetic test fixture',
  ),
  ServingWeight.documented(
    foodId: sampleFood.id,
    unit: ServingUnit.bowl,
    gramsPerUnit: 150,
    source: 'Synthetic test fixture',
  ),
  ServingWeight.documented(
    foodId: sampleGrain.id,
    unit: ServingUnit.katori,
    gramsPerUnit: 120,
    source: 'Synthetic test fixture',
  ),
  ServingWeight.documented(
    foodId: sampleGrain.id,
    unit: ServingUnit.cup,
    gramsPerUnit: 160,
    source: 'Synthetic test fixture',
  ),
  ServingWeight.documented(
    foodId: 'fixture-beans',
    unit: ServingUnit.katori,
    gramsPerUnit: 100,
    source: 'Synthetic test fixture',
  ),
  ServingWeight.documented(
    foodId: sampleRecipe.id,
    unit: ServingUnit.katori,
    gramsPerUnit: 150,
    source: 'Synthetic test fixture',
  ),
]);

PortionConverter createSamplePortionConverter() {
  final converter = PortionConverter();
  for (final weight in sampleServingWeights) {
    converter.setWeight(weight);
  }
  return converter;
}
