import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/router/router_consts.dart';
import 'package:tech_nest_admin/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:tech_nest_admin/features/auth/presentation/screens/login_screen.dart';
import 'package:tech_nest_admin/test_screen.dart';

class AppRouter {
  const AppRouter._();

  static GoRouter get routes => GoRouter(
    initialLocation: RouterConsts.loginPath,
    routes: [
      GoRoute(
        path: RouterConsts.loginPath,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<AuthCubit>(),
          child: const LoginScreen(),
        ),
      ),
      GoRoute(path: "/test", builder: (context, state) => const TestScreen()),
    ],
  );
}
