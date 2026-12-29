import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/models/nutrition.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../dashboard/nutrient_cards.dart';

/// Daily energy summary card with dotted arc and 3-column macro tiles
/// (`docs/design.md` §9.1-9.3).
class DailyEnergyCard extends StatelessWidget {
  const DailyEnergyCard({
    super.key,
    required this.nutrition,
    required this.statusLabel,
    this.targetKcal = 2000,
  });

  final Nutrition nutrition;
  final String statusLabel;
  final double targetKcal;

  @override
  Widget build(BuildContext context) {
    final colors = context.aaharColors;
    final theme = Theme.of(context);
    final kcal = nutrition.energyKcal ?? 0;
    final progress = targetKcal > 0 ? (kcal / targetKcal).clamp(0.0, 1.0) : 0.0;

    return Card(
      color: colors.bgSurface,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Daily summary', style: theme.textTheme.titleLarge),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.chipBg,
                    borderRadius: BorderRadius.circular(AppRadii.sm),
                    border: Border.all(color: colors.borderSubtle),
                  ),
                  child: Text(
                    statusLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            if (nutrition.isIncomplete) ...[
              const SizedBox(height: 6),
              Text(
                'Summary incomplete — some nutrients are unknown',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.statusWarning,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: SizedBox(
                width: 170,
                height: 112,
                child: CustomPaint(
                  painter: _DottedArcPainter(
                    progress: progress,
                    activeColor: colors.macroCalorie,
                    inactiveColor: colors.borderStrong,
                  ),
                  child: Align(
                    alignment: const Alignment(0, 0.55),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          formatNutrientAmount(nutrition.energyKcal, 'kcal')
                              .replaceFirst(' kcal', ''),
                          style: theme.textTheme.displaySmall,
                        ),
                        Text(
                          'kcal',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.accentCalorieText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: _MacroTile(
                    label: 'Protein',
                    value: formatNutrientAmount(nutrition.proteinG, 'g'),
                    accent: colors.macroProtein,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _MacroTile(
                    label: 'Carbs',
                    value: formatNutrientAmount(nutrition.carbohydrateG, 'g'),
                    accent: colors.macroCarb,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _MacroTile(
                    label: 'Fat',
                    value: formatNutrientAmount(nutrition.fatG, 'g'),
                    accent: colors.macroFat,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MacroTile extends StatelessWidget {
  const _MacroTile({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colors = context.aaharColors;
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: colors.bgSurfaceElevated,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.labelMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _DottedArcPainter extends CustomPainter {
  _DottedArcPainter({
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
  });

  final double progress;
  final Color activeColor;
  final Color inactiveColor;

  @override
  void paint(Canvas canvas, Size size) {
    const dotCount = 24;
    const startAngle = math.pi;
    const sweepAngle = math.pi;
    final center = Offset(size.width / 2, size.height - 14);
    final radius = math.min(size.width / 2 - 12, size.height - 20);
    final activeDots = (dotCount * progress).round();

    for (var i = 0; i < dotCount; i++) {
      final t = i / (dotCount - 1);
      final angle = startAngle + sweepAngle * t;
      final dx = center.dx + radius * math.cos(angle);
      final dy = center.dy + radius * math.sin(angle);
      final paint = Paint()
        ..color = i < activeDots ? activeColor : inactiveColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(dx, dy), 3.2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DottedArcPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.activeColor != activeColor ||
      oldDelegate.inactiveColor != inactiveColor;
}
