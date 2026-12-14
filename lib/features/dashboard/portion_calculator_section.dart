import 'package:material_ui/material_ui.dart';

import '../../core/models/food.dart';
import '../../core/models/nutrition.dart';
import '../../core/nutrition/portion_calculator.dart';
import 'nutrient_cards.dart';

class PortionCalculatorSection extends StatefulWidget {
  const PortionCalculatorSection({super.key, required this.food});

  final Food food;

  @override
  State<PortionCalculatorSection> createState() => _PortionCalculatorState();
}

class _PortionCalculatorState extends State<PortionCalculatorSection> {
  static const initialGrams = '100';
  final controller = TextEditingController(text: initialGrams);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Nutrition? result;
    String? errorText;
    try {
      result = calculateFromGrams(widget.food, controller.text);
    } on FormatException catch (error) {
      errorText = error.message;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Portion calculator', style: theme.textTheme.headlineMedium),
        Text(widget.food.name),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'Portion weight (g)',
            errorText: errorText,
            errorMaxLines: 3,
          ),
          onChanged: (_) => setState(() {}),
        ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            onPressed: () => setState(() => controller.text = initialGrams),
            child: const Text('Reset to 100 g'),
          ),
        ),
        if (result != null) ...[
          Text('Nutrition for this portion', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          NutrientCards(nutrition: result),
        ],
      ],
    );
  }
}
