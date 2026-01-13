import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_nest_admin/core/router/app_router.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';
import 'package:tech_nest_admin/core/services/local/cache/shared_preferences_service.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';
import 'package:tech_nest_admin/core/services/remote/dio_consumer.dart';
import 'package:tech_nest_admin/core/services/remote/dio_interceptor.dart';
import 'package:tech_nest_admin/core/app_lifecycle/data/data_source/app_lifecycle_remote_data_source.dart';
import 'package:tech_nest_admin/core/app_lifecycle/data/repositories/app_lifecycle_repo_impl.dart';
import 'package:tech_nest_admin/core/app_lifecycle/domain/repositories/app_lifecycle_repo.dart';
import 'package:tech_nest_admin/core/app_lifecycle/domain/use_cases/logout_use_case.dart';
import 'package:tech_nest_admin/features/auth/di/auth_di.dart';
import 'package:tech_nest_admin/features/categories/di/categories_di.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  final SharedPreferences pref = await SharedPreferences.getInstance();

  sl.registerLazySingleton<CacheService>(() => SharedPreferencesService(pref));

  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(sl<Dio>()));

  sl.registerLazySingleton(
    () => AppLifecycleRemoteDataSource(sl<ApiConsumer>()),
  );

  sl.registerLazySingleton<AppLifecycleRepo>(
    () => AppLifecycleRepoImpl(sl<AppLifecycleRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => LogoutUseCase(sl<AppLifecycleRepo>()));

  sl.registerFactory(
    () => DioInterceptor(
      cacheService: sl<CacheService>(),
      onUnAuthorized: () async {
        await sl<LogoutUseCase>().call();
        AppRouter.navigateToLoginScreen();
      },
    ),
  );
  sl.registerFactory(
    () => LogInterceptor(
      error: true,
      request: true,
      requestBody: true,
      requestHeader: true,
      responseHeader: true,
      responseBody: true,
    ),
  );

  initAuthDI(sl);
  initCategoriesDI(sl);
}
