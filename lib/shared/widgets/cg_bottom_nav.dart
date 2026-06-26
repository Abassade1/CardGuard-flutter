import 'package:flutter/material.dart';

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
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: alertBadgeCount > 0
              ? Badge(
                  label: Text('$alertBadgeCount'),
                  child: const Icon(Icons.notifications_outlined),
                )
              : const Icon(Icons.notifications_outlined),
          activeIcon: alertBadgeCount > 0
              ? Badge(
                  label: Text('$alertBadgeCount'),
                  child: const Icon(Icons.notifications),
                )
              : const Icon(Icons.notifications),
          label: 'Alerts',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.credit_card_outlined),
          activeIcon: Icon(Icons.credit_card),
          label: 'Cards',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          activeIcon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ],
    );
  }
}
