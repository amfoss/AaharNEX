import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

enum AaharNavTab { home, diary, foods, settings }

/// Exact 5-item bottom navigation from `docs/design.md` (§8.2):
/// Home, Diary, Add (+), Foods, Settings.
class AaharBottomNav extends StatelessWidget {
  const AaharBottomNav({
    super.key,
    required this.activeTab,
    required this.onSelectTab,
    required this.onAddMeal,
  });

  final AaharNavTab activeTab;
  final ValueChanged<AaharNavTab> onSelectTab;
  final VoidCallback onAddMeal;

  @override
  Widget build(BuildContext context) {
    final colors = context.aaharColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = isDark
        ? colors.accentPrimary
        : colors.accentCalorieText;

    return Container(
      decoration: BoxDecoration(
        color: colors.bgCanvas,
        border: Border(top: BorderSide(color: colors.borderSubtle)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home,
                label: 'Home',
                selected: activeTab == AaharNavTab.home,
                activeColor: activeColor,
                inactiveColor: colors.textMuted,
                onTap: () => onSelectTab(AaharNavTab.home),
              ),
              _NavItem(
                icon: Icons.calendar_today_outlined,
                activeIcon: Icons.calendar_today,
                label: 'Diary',
                selected: activeTab == AaharNavTab.diary,
                activeColor: activeColor,
                inactiveColor: colors.textMuted,
                onTap: () => onSelectTab(AaharNavTab.diary),
              ),
              // Central Add (+) control
              Semantics(
                button: true,
                label: 'Add meal',
                child: InkWell(
                  onTap: onAddMeal,
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: colors.accentPrimary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.add,
                      color: colors.accentPrimaryText,
                      size: 28,
                    ),
                  ),
                ),
              ),
              _NavItem(
                icon: Icons.restaurant_menu_outlined,
                activeIcon: Icons.restaurant_menu,
                label: 'Foods',
                selected: activeTab == AaharNavTab.foods,
                activeColor: activeColor,
                inactiveColor: colors.textMuted,
                onTap: () => onSelectTab(AaharNavTab.foods),
              ),
              _NavItem(
                icon: Icons.settings_outlined,
                activeIcon: Icons.settings,
                label: 'Settings',
                selected: activeTab == AaharNavTab.settings,
                activeColor: activeColor,
                inactiveColor: colors.textMuted,
                onTap: () => onSelectTab(AaharNavTab.settings),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? activeColor : inactiveColor;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(selected ? activeIcon : icon, color: color, size: 22),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
