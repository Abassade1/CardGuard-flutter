import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class CgBottomNav extends StatelessWidget {
  const CgBottomNav({
    required this.currentIndex,
    required this.onTap,
    this.alertBadgeCount = 0,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final int alertBadgeCount;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
            width: 0.5,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        items: [
          const BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xxs),
              child: Icon(Icons.dashboard_rounded, size: 22),
            ),
            activeIcon: Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xxs),
              child: Icon(Icons.dashboard_rounded, size: 22),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
              child: alertBadgeCount > 0
                  ? Badge(
                      label: Text(
                        '$alertBadgeCount',
                        style: const TextStyle(fontSize: 9),
                      ),
                      child: const Icon(
                        Icons.notifications_outlined,
                        size: 22,
                      ),
                    )
                  : const Icon(Icons.notifications_outlined, size: 22),
            ),
            activeIcon: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
              child: alertBadgeCount > 0
                  ? Badge(
                      label: Text(
                        '$alertBadgeCount',
                        style: const TextStyle(fontSize: 9),
                      ),
                      child: const Icon(
                        Icons.notifications_rounded,
                        size: 22,
                      ),
                    )
                  : const Icon(Icons.notifications_rounded, size: 22),
            ),
            label: 'Alerts',
          ),
          const BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xxs),
              child: Icon(Icons.credit_card_outlined, size: 22),
            ),
            activeIcon: Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xxs),
              child: Icon(Icons.credit_card, size: 22),
            ),
            label: 'Cards',
          ),
          const BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xxs),
              child: Icon(Icons.person_outline_rounded, size: 22),
            ),
            activeIcon: Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xxs),
              child: Icon(Icons.person_rounded, size: 22),
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
