import 'package:material_ui/material_ui.dart';

import '../../../core/models/nutrition.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../dashboard/nutrient_cards.dart';
import 'food_image.dart';

/// Photo-based meal card for Home Dashboard (`docs/design.md` §6.2 & §9.7).
class MealPhotoCard extends StatelessWidget {
  const MealPhotoCard({
    super.key,
    required this.title,
    required this.timeLabel,
    required this.itemsSummary,
    required this.nutrition,
    required this.onEdit,
    required this.onDelete,
    this.imageAssetPath,
  });

  final String title;
  final String timeLabel;
  final String itemsSummary;
  final Nutrition nutrition;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final String? imageAssetPath;

  @override
  Widget build(BuildContext context) {
    final colors = context.aaharColors;
    final theme = Theme.of(context);

    return Card(
      color: colors.bgSurfaceMeal,
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FoodImage(
              assetPath: imageAssetPath,
              width: 112,
              height: 112,
              borderRadius: AppRadii.mealImage,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: theme.textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        timeLabel,
                        style: theme.textTheme.labelMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatNutrientAmount(nutrition.energyKcal, 'kcal'),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.accentCalorieText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    itemsSummary,
                    style: theme.textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  NutrientInlineSummary(nutrition: nutrition),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        tooltip: 'Edit meal',
                        visualDensity: VisualDensity.compact,
                        onPressed: onEdit,
                        icon: Icon(
                          Icons.edit_outlined,
                          size: 18,
                          color: colors.iconSecondary,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Delete meal',
                        visualDensity: VisualDensity.compact,
                        onPressed: onDelete,
                        icon: Icon(
                          Icons.delete_outline,
                          size: 18,
                          color: colors.statusError,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
