import '../models/meal.dart';
import '../models/nutrition.dart';
import 'portion_calculator.dart';

Nutrition nutritionForMeal(Meal meal) =>
    sumNutrition(meal.items.map(nutritionForPortion));

/// The caller selects the meals for one day. An empty day has zero logged intake.
Nutrition nutritionForDay(Iterable<Meal> mealsForDay) =>
    sumNutrition(mealsForDay.map(nutritionForMeal));

Nutrition sumNutrition(Iterable<Nutrition> contributions) {
  double? add(double? total, double? amount) =>
      total == null || amount == null ? null : total + amount;

  double? energy = 0, protein = 0, carbohydrate = 0, fat = 0;
  for (final nutrients in contributions) {
    energy = add(energy, nutrients.energyKcal);
    protein = add(protein, nutrients.proteinG);
    carbohydrate = add(carbohydrate, nutrients.carbohydrateG);
    fat = add(fat, nutrients.fatG);
  }
  return Nutrition(
    energyKcal: energy,
    proteinG: protein,
    carbohydrateG: carbohydrate,
    fatG: fat,
  );
}
