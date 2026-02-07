import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tech_nest_admin/presentation/shell/bottom_nav_app_bar.dart';

class AppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AppShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: BottomNavAppBar(navigationShell: navigationShell),
      ),
    );
  }
}
