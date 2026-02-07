import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tech_nest_admin/presentation/shell/nav_item.dart';

class BottomNavAppBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const BottomNavAppBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final currentIndex = navigationShell.currentIndex;

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: navigationShell.goBranch,
      items: [
        BottomNavigationBarItem(
          icon: NavItem(
            icon: Icons.category,
            label: "Categories",
            isSelected: currentIndex == 0,
            onTap: () => navigationShell.goBranch(currentIndex),
          ),
          label: "",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.category),
          activeIcon: NavItem(
            icon: Icons.category,
            label: "Categories",
            isSelected: currentIndex == 0,
            onTap: () => navigationShell.goBranch(currentIndex),
          ),
          label: "",
        ),
      ],
    );
  }
}
