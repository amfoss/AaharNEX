import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

/// Reusable food image with `BoxFit.cover` and offline/missing-asset fallback
/// (`docs/design.md` §6.2-6.3).
class FoodImage extends StatelessWidget {
  const FoodImage({
    super.key,
    this.assetPath,
    this.width = 56,
    this.height = 56,
    this.borderRadius = AppRadii.md,
    this.fallbackIcon = Icons.restaurant_outlined,
  });

  final String? assetPath;
  final double width;
  final double height;
  final double borderRadius;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final colors = context.aaharColors;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        width: width,
        height: height,
        child: assetPath == null || assetPath!.isEmpty
            ? _FallbackBox(colors: colors, icon: fallbackIcon)
            : Image.asset(
                assetPath!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    _FallbackBox(colors: colors, icon: fallbackIcon),
              ),
      ),
    );
  }
}

class _FallbackBox extends StatelessWidget {
  const _FallbackBox({required this.colors, required this.icon});

  final AaharColors colors;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.bgSurfaceElevated,
        border: Border.all(color: colors.borderSubtle),
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Center(
        child: Icon(icon, color: colors.iconSecondary, size: 24),
      ),
    );
  }
}
