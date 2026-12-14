/// Nutrient amounts. A null value means the amount is unknown.
final class Nutrition {
  Nutrition({
    required this.energyKcal,
    required this.proteinG,
    required this.carbohydrateG,
    required this.fatG,
  }) {
    _validate(energyKcal, 'energyKcal');
    _validate(proteinG, 'proteinG');
    _validate(carbohydrateG, 'carbohydrateG');
    _validate(fatG, 'fatG');
  }

  final double? energyKcal;
  final double? proteinG;
  final double? carbohydrateG;
  final double? fatG;

  bool get isIncomplete =>
      energyKcal == null ||
      proteinG == null ||
      carbohydrateG == null ||
      fatG == null;

  static void _validate(double? value, String name) {
    if (value != null && (!value.isFinite || value < 0)) {
      throw ArgumentError.value(value, name, 'Must be finite and nonnegative');
    }
  }
}
