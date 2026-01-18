import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';
import 'package:tech_nest_admin/features/categories/data/data_source/categories_remote_data_source.dart';
import 'package:tech_nest_admin/features/categories/data/repositories/categories_repo_impl.dart';
import 'package:tech_nest_admin/features/categories/domain/repositories/categories_repo.dart';
import 'package:tech_nest_admin/features/categories/domain/use_cases/add_category_use_case.dart';
import 'package:tech_nest_admin/features/categories/domain/use_cases/delete_category_use_case.dart';
import 'package:tech_nest_admin/features/categories/domain/use_cases/get_categories_use_case.dart';
import 'package:tech_nest_admin/features/categories/domain/use_cases/update_category_use_case.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';

void initCategoriesDI(GetIt sl) {
  sl.registerLazySingleton(() => CategoriesRemoteDataSource(sl<ApiConsumer>()));

  sl.registerLazySingleton<CategoriesRepo>(
    () => CategoriesRepoImpl(sl<CategoriesRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => AddCategoryUseCase(sl<CategoriesRepo>()));
  sl.registerLazySingleton(() => UpdateCategoryUseCase(sl<CategoriesRepo>()));
  sl.registerLazySingleton(() => DeleteCategoryUseCase(sl<CategoriesRepo>()));
  sl.registerLazySingleton(() => GetCategoriesUseCase(sl<CategoriesRepo>()));

  sl.registerFactory(
    () => CategoriesCubit(
      sl<AddCategoryUseCase>(),
      sl<UpdateCategoryUseCase>(),
      sl<DeleteCategoryUseCase>(),
      sl<GetCategoriesUseCase>(),
    ),
  );

  sl.registerLazySingleton(() => ImagePicker());
}
