import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/cubits/fetch_categories_cubit/fetch_categories_cubit.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/router/router_consts.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';
import 'package:tech_nest_admin/core/utils/auth/auth_notifire.dart';
import 'package:tech_nest_admin/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:tech_nest_admin/features/auth/presentation/screens/login_screen.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/features/categories/presentation/screens/categories_screen.dart';
import 'package:tech_nest_admin/features/products/presentation/cubit/products_cubit.dart';
import 'package:tech_nest_admin/features/products/presentation/screens/product_details_screen.dart';
import 'package:tech_nest_admin/features/products/presentation/screens/products_screen.dart';
import 'package:tech_nest_admin/features/settings/presentation/screens/settings_screen.dart';
import 'package:tech_nest_admin/shell/app_shell.dart';

class AppRouter {
  static final AuthNotifire _authNotifire = sl<AuthNotifire>();

  AppRouter._();

  static final GoRouter routes = GoRouter(
    initialLocation: sl<CacheService>().containsKey(ApiKeys.token)
        ? RouterConsts.categoriesScreenPath
        : RouterConsts.loginScreenPath,
    routes: [
      _authRoutes,
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(routes: [_categoriesRoutes]),
          StatefulShellBranch(routes: [_productsRoutes]),
          StatefulShellBranch(routes: [_settingsRoutes]),
        ],
      ),
    ],
    redirect: (context, state) {
      final bool isAuth = _authNotifire.isAuth;
      final bool isLoggedIn =
          state.matchedLocation == RouterConsts.loginScreenPath;

      if (!isAuth && !isLoggedIn) {
        return RouterConsts.loginScreenPath;
      } else if (isAuth && isLoggedIn) {
        return RouterConsts.categoriesScreenPath;
      }
      return null;
    },
    refreshListenable: _authNotifire,
  );

  static final GoRoute _authRoutes = GoRoute(
    path: RouterConsts.loginScreenPath,
    builder: (context, state) => BlocProvider(
      create: (context) => sl<AuthCubit>(),
      child: const LoginScreen(),
    ),
  );

  static final GoRoute _categoriesRoutes = GoRoute(
    path: RouterConsts.categoriesScreenPath,
    builder: (context, state) => BlocProvider(
      create: (context) => sl<CategoriesCubit>()..fetchCategories(),
      child: const CategoriesScreen(),
    ),
  );

  static final GoRoute _productsRoutes = GoRoute(
    path: RouterConsts.productsScreenPath,
    builder: (context, state) {
      final extra = state.extra as String?;

      return BlocProvider(
        create: (context) => sl<ProductsCubit>()
          ..fetchProducts(
            categoryId: int.tryParse(
              state.uri.queryParameters['categoryId'] ?? '',
            ),
          ),
        child: ProductsScreen(appBarTitle: extra),
      );
    },
    routes: [
      GoRoute(
        path: RouterConsts.productDetailsScreenPath,
        builder: (context, state) {
          final Map<String, dynamic> extra =
              state.extra! as Map<String, dynamic>;

          return BlocProvider(
            create: (context) => sl<FetchCategoriesCubit>()..fetchCategories(),
            child: ProductDetailsScreen(
              product: extra['product'],
              onDelete: extra['onDelete'],
            ),
          );
        },
      ),
    ],
  );

  static final GoRoute _settingsRoutes = GoRoute(
    path: RouterConsts.settingsScreenPath,
    builder: (context, state) => const SettingsScreen(),
  );
}
