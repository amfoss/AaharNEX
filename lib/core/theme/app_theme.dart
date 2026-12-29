import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Centralized Retro Ember Dark and Light themes (`docs/design.md` §4-7).
class AppTheme {
  AppTheme._();

  static ThemeData dark() => _build(Brightness.dark, AaharColors.dark);

  static ThemeData light() => _build(Brightness.light, AaharColors.light);

  static ThemeData _build(Brightness brightness, AaharColors colors) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.accentPrimary,
      onPrimary: colors.accentPrimaryText,
      primaryContainer: colors.accentPrimarySoft,
      onPrimaryContainer: colors.accentCalorieText,
      secondary: colors.accentSecondary,
      onSecondary: isDark ? const Color(0xFF002B4F) : Colors.white,
      secondaryContainer: colors.accentSecondarySoft,
      onSecondaryContainer: colors.accentSecondary,
      tertiary: colors.macroCarb,
      onTertiary: isDark ? const Color(0xFF280057) : Colors.white,
      error: colors.statusError,
      onError: isDark ? const Color(0xFF690005) : Colors.white,
      surface: colors.bgSurface,
      onSurface: colors.textPrimary,
      onSurfaceVariant: colors.textSecondary,
      surfaceContainerLowest: colors.bgCanvas,
      surfaceContainerLow: colors.bgSurface,
      surfaceContainer: colors.bgSurfaceMeal,
      surfaceContainerHigh: colors.bgSurfaceElevated,
      outline: colors.borderStrong,
      outlineVariant: colors.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.bgCanvas,
      textTheme: AppTypography.textTheme(colors),
      extensions: [colors],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.bgCanvas,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colors.bgSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),
          side: BorderSide(color: colors.borderSubtle),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.accentPrimary,
          foregroundColor: colors.accentPrimaryText,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.textPrimary,
          side: BorderSide(color: colors.borderSubtle),
          minimumSize: const Size(0, 44),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.chipBg,
        labelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: colors.textSecondary,
        ),
        side: BorderSide(color: colors.borderSubtle),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.bgSurfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: colors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: colors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: colors.accentPrimary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.borderSubtle,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
