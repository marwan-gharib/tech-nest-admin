import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/router/router_consts.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';
import 'package:tech_nest_admin/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:tech_nest_admin/features/auth/presentation/screens/login_screen.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/features/categories/presentation/screens/categories_screen.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  const AppRouter._();

  static GoRouter get routes => GoRouter(
    initialLocation: sl<CacheService>().containsKey(ApiKeys.token)
        ? RouterConsts.categoriesScreenPath
        : RouterConsts.loginScreenPath,
    routes: [authRoutes, categoriesRoutes],
  );

  static GoRoute get authRoutes => GoRoute(
    path: RouterConsts.loginScreenPath,
    builder: (context, state) => BlocProvider(
      create: (context) => sl<AuthCubit>(),
      child: const LoginScreen(),
    ),
  );

  static GoRoute get categoriesRoutes => GoRoute(
    path: RouterConsts.categoriesScreenPath,
    builder: (context, state) => BlocProvider(
      create: (context) => sl<CategoriesCubit>()..fetchCategory(),
      child: const CategoriesScreen(),
    ),
  );

  static void navigateToLoginScreen() {
    rootNavigatorKey.currentState?.pushNamedAndRemoveUntil(
      RouterConsts.loginScreenPath,
      (route) => false,
    );
  }
}
