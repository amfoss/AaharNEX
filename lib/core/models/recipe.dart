import 'food.dart';

final class RecipeIngredient {
  RecipeIngredient({required this.food, required this.grams}) {
    if (!grams.isFinite || grams <= 0) {
      throw ArgumentError.value(grams, 'grams', 'Must be finite and positive');
    }
  }

  final Food food;
  final double grams;
}

/// One preparation with a documented ingredient list and finished batch weight.
final class Recipe {
  Recipe({
    required this.id,
    required this.name,
    required List<RecipeIngredient> ingredients,
    required this.cookedYieldGrams,
    required this.preparationNotes,
  }) : ingredients = List.unmodifiable(ingredients) {
    if (id.trim().isEmpty || name.trim().isEmpty) {
      throw ArgumentError('A recipe needs an identifier and a name.');
    }
    if (this.ingredients.isEmpty) {
      throw ArgumentError('A recipe needs at least one ingredient.');
    }
    if (!cookedYieldGrams.isFinite || cookedYieldGrams <= 0) {
      throw ArgumentError.value(
        cookedYieldGrams,
        'cookedYieldGrams',
        'Must be finite and positive',
      );
    }
    if (preparationNotes.trim().isEmpty) {
      throw ArgumentError('Document the preparation assumptions.');
    }
  }

  final String id;
  final String name;
  final List<RecipeIngredient> ingredients;
  final double cookedYieldGrams;
  final String preparationNotes;
}
