import 'package:material_ui/material_ui.dart';

import 'core/models/nutrition.dart';
import 'core/theme/app_theme.dart';
import 'features/dashboard/dashboard_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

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
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: DashboardScreen(
        summary: sampleSummary,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
