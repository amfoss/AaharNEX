import 'package:material_ui/material_ui.dart';

import 'core/models/nutrition.dart';
import 'features/dashboard/dashboard_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final sampleSummary = Nutrition(
      energyKcal: 480,
      proteinG: 18.5,
      carbohydrateG: 100,
      fatG: 5,
    );
    return MaterialApp(
      title: 'AaharNEX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF215942)),
      ),
      home: DashboardScreen(summary: sampleSummary),
    );
  }
}
