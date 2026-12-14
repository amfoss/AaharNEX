enum ServingUnit { gram, piece, bowl, cup, katori }

enum PortionOrigin { unspecified, measured, estimated, personalized }

/// An immutable food-specific conversion, retained by confirmed meal items.
final class ServingWeight {
  ServingWeight.documented({
    required this.foodId,
    required this.unit,
    required this.gramsPerUnit,
    required String source,
  }) : source = source,
       origin = PortionOrigin.estimated {
    if (source.trim().isEmpty) {
      throw ArgumentError.value(
        source,
        'source',
        'A documented weight needs a source',
      );
    }
    _validate();
  }

  ServingWeight.personal({
    required this.foodId,
    required this.unit,
    required this.gramsPerUnit,
  }) : source = null,
       origin = PortionOrigin.personalized {
    _validate();
  }

  final String foodId;
  final ServingUnit unit;
  final double gramsPerUnit;
  final String? source;
  final PortionOrigin origin;

  void _validate() {
    if (foodId.trim().isEmpty) {
      throw ArgumentError.value(
        foodId,
        'foodId',
        'A food identifier is required',
      );
    }
    if (unit == ServingUnit.gram) {
      throw ArgumentError.value(
        unit,
        'unit',
        'Direct grams do not need a mapping',
      );
    }
    if (!gramsPerUnit.isFinite || gramsPerUnit <= 0) {
      throw ArgumentError.value(
        gramsPerUnit,
        'gramsPerUnit',
        'Must be finite and positive',
      );
    }
  }
}
