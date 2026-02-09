import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';
import 'package:tech_nest_admin/core/theme/cubit/theme_cubit.dart';
import 'package:tech_nest_admin/core/utils/auth/auth_notifire.dart';
import 'package:tech_nest_admin/features/settings/presentation/widgets/theme_toggle_switch.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final ValueNotifier<bool> _isDarkNotifire;

  @override
  void initState() {
    _isDarkNotifire = ValueNotifier<bool>(false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _isDarkNotifire.value =
          context.read<ThemeCubit>().state == ThemeMode.dark ||
          (context.read<ThemeCubit>().state == ThemeMode.system &&
              MediaQuery.platformBrightnessOf(context) == Brightness.dark);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ValueListenableBuilder(
                valueListenable: _isDarkNotifire,
                builder: (_, value, _) {
                  return ThemeToggleSwitch(
                    isDark: value,
                    onToggle: (value) {
                      _isDarkNotifire.value = value;
                      context.read<ThemeCubit>().toggleTheme();
                    },
                  );
                },
              ),
              ElevatedButton(
                onPressed: () {
                  sl<CacheService>().clear();
                  sl<AuthNotifire>().logout();
                },
                child: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
