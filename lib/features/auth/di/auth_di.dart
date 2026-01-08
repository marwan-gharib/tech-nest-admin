import 'package:get_it/get_it.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';
import 'package:tech_nest_admin/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:tech_nest_admin/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:tech_nest_admin/features/auth/domain/use_cases/auth_login_use_case.dart';
import 'package:tech_nest_admin/features/auth/domain/use_cases/auth_logout_use_case.dart';
import 'package:tech_nest_admin/features/auth/domain/use_cases/validate_token_use_case.dart';
import 'package:tech_nest_admin/features/auth/presentation/cubit/auth_cubit.dart';

void initAuthDI(GetIt sl) {
  sl.registerLazySingleton(() => AuthRemoteDataSource(sl<ApiConsumer>()));

  sl.registerLazySingleton(() => AuthRepoImpl(sl<AuthRemoteDataSource>()));

  sl.registerLazySingleton(() => AuthLoginUseCase(sl<AuthRepoImpl>()));
  sl.registerLazySingleton(() => AuthLogoutUseCase(sl<AuthRepoImpl>()));
  sl.registerLazySingleton(() => ValidateTokenUseCase(sl<AuthRepoImpl>()));

  sl.registerFactory(
    () => AuthCubit(
      sl<AuthLoginUseCase>(),
      sl<AuthLogoutUseCase>(),
      sl<ValidateTokenUseCase>(),
    ),
  );
}
