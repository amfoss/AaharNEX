import 'dart:io';

import 'package:nutrition_tracker/core/fixtures/sample_food.dart';
import 'package:nutrition_tracker/core/nutrition/portion_calculator.dart';

void main(List<String> args) {
  if (args.length != 1) {
    stderr.writeln('Usage: dart run bin/portion_calculator.dart <grams>');
    exitCode = 64;
    return;
  }
  try {
    final nutrition = calculateFromGrams(sampleFood, args.single);
    String amount(double? value, String unit) =>
        value == null ? 'Unknown' : '$value $unit';
    stdout.writeln('${sampleFood.name} · ${args.single.trim()} g');
    stdout.writeln('Calories: ${amount(nutrition.energyKcal, 'kcal')}');
    stdout.writeln('Protein: ${amount(nutrition.proteinG, 'g')}');
    stdout.writeln('Carbohydrates: ${amount(nutrition.carbohydrateG, 'g')}');
    stdout.writeln('Fat: ${amount(nutrition.fatG, 'g')}');
  } on FormatException catch (error) {
    stderr.writeln(error.message);
    exitCode = 64;
  }
}
