import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

/// Branded top app bar using the official AaharNEX logo (`docs/design.md` §8.1).
class AaharAppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AaharAppHeader({
    super.key,
    required this.onToggleTheme,
    this.title = 'AaharNEX',
  });

  final VoidCallback onToggleTheme;
  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colors = context.aaharColors;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AppBar(
      titleSpacing: AppSpacing.screenHorizontal,
      title: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/branding/aaharnex_logo.png',
              width: 28,
              height: 28,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Icon(
                Icons.eco_outlined,
                size: 24,
                color: colors.accentPrimary,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: isDark ? 'Switch to Light theme' : 'Switch to Dark theme',
          onPressed: onToggleTheme,
          icon: Icon(
            isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            color: colors.iconPrimary,
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
      ],
    );
  }
}
