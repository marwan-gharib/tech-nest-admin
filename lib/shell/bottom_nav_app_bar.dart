import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tech_nest_admin/core/router/router_consts.dart';
import 'package:tech_nest_admin/shell/nav_item.dart';

class BottomNavAppBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const BottomNavAppBar({required this.navigationShell, super.key});

  @override
  Widget build(BuildContext context) {
    final currentIndex = navigationShell.currentIndex;

    final String location = GoRouterState.of(context).uri.toString();

    final rootPaths = [
      RouterConsts.categoriesScreenPath,
      RouterConsts.productsScreenPath,
      RouterConsts.settingsScreenPath,
    ];

    if (!rootPaths.contains(location)) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withValues(alpha: 0.08),
            blurRadius: 20,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          NavItem(
            icon: Icons.category,
            label: "Categories",
            isSelected: currentIndex == 0,
            onTap: () => navigationShell.goBranch(0),
          ),
          NavItem(
            icon: Icons.store,
            label: "Products",
            isSelected: currentIndex == 1,
            onTap: () => navigationShell.goBranch(1),
          ),
          NavItem(
            icon: Icons.settings_suggest_outlined,
            label: "Settings",
            isSelected: currentIndex == 2,
            onTap: () => navigationShell.goBranch(2),
          ),
        ],
      ),
    );
  }
}
