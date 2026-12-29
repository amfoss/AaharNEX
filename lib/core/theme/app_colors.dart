import 'package:material_ui/material_ui.dart';

/// Retro Ember colour tokens from `docs/design.md` (Section 4).
@immutable
class AaharColors extends ThemeExtension<AaharColors> {
  const AaharColors({
    required this.bgCanvas,
    required this.bgSurface,
    required this.bgSurfaceMeal,
    required this.bgSurfaceElevated,
    required this.bgSurfaceControl,
    required this.borderSubtle,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textDisabled,
    required this.iconPrimary,
    required this.iconSecondary,
    required this.accentPrimary,
    required this.accentPrimaryPressed,
    required this.accentPrimaryText,
    required this.accentPrimarySoft,
    required this.accentCalorieText,
    required this.chipBg,
    required this.accentSecondary,
    required this.accentSecondarySoft,
    required this.macroCalorie,
    required this.macroProtein,
    required this.macroCarb,
    required this.macroFat,
    required this.statusError,
    required this.statusWarning,
    required this.statusSuccess,
  });

  final Color bgCanvas;
  final Color bgSurface;
  final Color bgSurfaceMeal;
  final Color bgSurfaceElevated;
  final Color bgSurfaceControl;
  final Color borderSubtle;
  final Color borderStrong;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textDisabled;
  final Color iconPrimary;
  final Color iconSecondary;
  final Color accentPrimary;
  final Color accentPrimaryPressed;
  final Color accentPrimaryText;
  final Color accentPrimarySoft;
  final Color accentCalorieText;
  final Color chipBg;
  final Color accentSecondary;
  final Color accentSecondarySoft;
  final Color macroCalorie;
  final Color macroProtein;
  final Color macroCarb;
  final Color macroFat;
  final Color statusError;
  final Color statusWarning;
  final Color statusSuccess;

  static const dark = AaharColors(
    bgCanvas: Color(0xFF151719),
    bgSurface: Color(0xFF1E1E20),
    bgSurfaceMeal: Color(0xFF202124),
    bgSurfaceElevated: Color(0xFF27282B),
    bgSurfaceControl: Color(0xFF202124),
    borderSubtle: Color(0xFF37393D),
    borderStrong: Color(0xFF484A50),
    textPrimary: Color(0xFFF5F5F6),
    textSecondary: Color(0xFFC2C3C6),
    textMuted: Color(0xFF92949A),
    textDisabled: Color(0xFF66686E),
    iconPrimary: Color(0xFFF2F2F3),
    iconSecondary: Color(0xFFB9BBC0),
    accentPrimary: Color(0xFFFF8D5F),
    accentPrimaryPressed: Color(0xFFF47C4D),
    accentPrimaryText: Color(0xFF171719),
    accentPrimarySoft: Color(0xFF3A2923),
    accentCalorieText: Color(0xFFFF994F),
    chipBg: Color(0xFF2A2A2E),
    accentSecondary: Color(0xFF3999F5),
    accentSecondarySoft: Color(0xFF1F3348),
    macroCalorie: Color(0xFFFF8D5F),
    macroProtein: Color(0xFF3999F5),
    macroCarb: Color(0xFFA878F4),
    macroFat: Color(0xFFF5B041),
    statusError: Color(0xFFFFB4AB),
    statusWarning: Color(0xFFF5B041),
    statusSuccess: Color(0xFF6FDBA5),
  );

  static const light = AaharColors(
    bgCanvas: Color(0xFFF6F4F0),
    bgSurface: Color(0xFFFEFEFE),
    bgSurfaceMeal: Color(0xFFFFFFFF),
    bgSurfaceElevated: Color(0xFFF7F7F6),
    bgSurfaceControl: Color(0xFFFFFFFF),
    borderSubtle: Color(0xFFE2E1DE),
    borderStrong: Color(0xFFCFCFCB),
    textPrimary: Color(0xFF17181B),
    textSecondary: Color(0xFF55575B),
    textMuted: Color(0xFF85868A),
    textDisabled: Color(0xFFB8B9BB),
    iconPrimary: Color(0xFF222328),
    iconSecondary: Color(0xFF686A70),
    accentPrimary: Color(0xFFFFA680),
    accentPrimaryPressed: Color(0xFFF28F66),
    accentPrimaryText: Color(0xFF171719),
    accentPrimarySoft: Color(0xFFFFF0E8),
    accentCalorieText: Color(0xFFE66E26),
    chipBg: Color(0xFFF1EFEA),
    accentSecondary: Color(0xFF2788E8),
    accentSecondarySoft: Color(0xFFEAF3FC),
    macroCalorie: Color(0xFFE66E26),
    macroProtein: Color(0xFF2788E8),
    macroCarb: Color(0xFF8E54E9),
    macroFat: Color(0xFFD68910),
    statusError: Color(0xFFBA1A1A),
    statusWarning: Color(0xFFD68910),
    statusSuccess: Color(0xFF1B7A4A),
  );

  @override
  AaharColors copyWith({
    Color? bgCanvas,
    Color? bgSurface,
    Color? bgSurfaceMeal,
    Color? bgSurfaceElevated,
    Color? bgSurfaceControl,
    Color? borderSubtle,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? textDisabled,
    Color? iconPrimary,
    Color? iconSecondary,
    Color? accentPrimary,
    Color? accentPrimaryPressed,
    Color? accentPrimaryText,
    Color? accentPrimarySoft,
    Color? accentCalorieText,
    Color? chipBg,
    Color? accentSecondary,
    Color? accentSecondarySoft,
    Color? macroCalorie,
    Color? macroProtein,
    Color? macroCarb,
    Color? macroFat,
    Color? statusError,
    Color? statusWarning,
    Color? statusSuccess,
  }) {
    return AaharColors(
      bgCanvas: bgCanvas ?? this.bgCanvas,
      bgSurface: bgSurface ?? this.bgSurface,
      bgSurfaceMeal: bgSurfaceMeal ?? this.bgSurfaceMeal,
      bgSurfaceElevated: bgSurfaceElevated ?? this.bgSurfaceElevated,
      bgSurfaceControl: bgSurfaceControl ?? this.bgSurfaceControl,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      textDisabled: textDisabled ?? this.textDisabled,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconSecondary: iconSecondary ?? this.iconSecondary,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentPrimaryPressed: accentPrimaryPressed ?? this.accentPrimaryPressed,
      accentPrimaryText: accentPrimaryText ?? this.accentPrimaryText,
      accentPrimarySoft: accentPrimarySoft ?? this.accentPrimarySoft,
      accentCalorieText: accentCalorieText ?? this.accentCalorieText,
      chipBg: chipBg ?? this.chipBg,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      accentSecondarySoft: accentSecondarySoft ?? this.accentSecondarySoft,
      macroCalorie: macroCalorie ?? this.macroCalorie,
      macroProtein: macroProtein ?? this.macroProtein,
      macroCarb: macroCarb ?? this.macroCarb,
      macroFat: macroFat ?? this.macroFat,
      statusError: statusError ?? this.statusError,
      statusWarning: statusWarning ?? this.statusWarning,
      statusSuccess: statusSuccess ?? this.statusSuccess,
    );
  }

  @override
  AaharColors lerp(ThemeExtension<AaharColors>? other, double t) {
    if (other is! AaharColors) return this;
    return AaharColors(
      bgCanvas: Color.lerp(bgCanvas, other.bgCanvas, t)!,
      bgSurface: Color.lerp(bgSurface, other.bgSurface, t)!,
      bgSurfaceMeal: Color.lerp(bgSurfaceMeal, other.bgSurfaceMeal, t)!,
      bgSurfaceElevated: Color.lerp(bgSurfaceElevated, other.bgSurfaceElevated, t)!,
      bgSurfaceControl: Color.lerp(bgSurfaceControl, other.bgSurfaceControl, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t)!,
      iconSecondary: Color.lerp(iconSecondary, other.iconSecondary, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      accentPrimaryPressed: Color.lerp(accentPrimaryPressed, other.accentPrimaryPressed, t)!,
      accentPrimaryText: Color.lerp(accentPrimaryText, other.accentPrimaryText, t)!,
      accentPrimarySoft: Color.lerp(accentPrimarySoft, other.accentPrimarySoft, t)!,
      accentCalorieText: Color.lerp(accentCalorieText, other.accentCalorieText, t)!,
      chipBg: Color.lerp(chipBg, other.chipBg, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      accentSecondarySoft: Color.lerp(accentSecondarySoft, other.accentSecondarySoft, t)!,
      macroCalorie: Color.lerp(macroCalorie, other.macroCalorie, t)!,
      macroProtein: Color.lerp(macroProtein, other.macroProtein, t)!,
      macroCarb: Color.lerp(macroCarb, other.macroCarb, t)!,
      macroFat: Color.lerp(macroFat, other.macroFat, t)!,
      statusError: Color.lerp(statusError, other.statusError, t)!,
      statusWarning: Color.lerp(statusWarning, other.statusWarning, t)!,
      statusSuccess: Color.lerp(statusSuccess, other.statusSuccess, t)!,
    );
  }
}

extension AaharColorsContext on BuildContext {
  AaharColors get aaharColors =>
      Theme.of(this).extension<AaharColors>() ?? AaharColors.dark;
}
