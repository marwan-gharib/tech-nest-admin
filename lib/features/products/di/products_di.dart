import 'package:get_it/get_it.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';
import 'package:tech_nest_admin/features/products/data/data_source/products_remote_data_source.dart';
import 'package:tech_nest_admin/features/products/data/repositories/products_repo_impl.dart';
import 'package:tech_nest_admin/features/products/domain/repositories/products_repo.dart';
import 'package:tech_nest_admin/features/products/domain/use_cases/add_product_use_case.dart';
import 'package:tech_nest_admin/features/products/domain/use_cases/delete_product_use_case.dart';
import 'package:tech_nest_admin/features/products/domain/use_cases/get_products_use_case.dart';
import 'package:tech_nest_admin/features/products/domain/use_cases/update_product_use_case.dart';
import 'package:tech_nest_admin/features/products/presentation/cubit/products_cubit.dart';

void initProductsDI(GetIt sl) {
  sl.registerLazySingleton(() => ProductsRemoteDataSource(sl<ApiConsumer>()));

  sl.registerLazySingleton<ProductsRepo>(
    () => ProductsRepoImpl(sl<ProductsRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => AddProductUseCase(sl<ProductsRepo>()));
  sl.registerLazySingleton(() => UpdateProductUseCase(sl<ProductsRepo>()));
  sl.registerLazySingleton(() => DeleteProductUseCase(sl<ProductsRepo>()));
  sl.registerLazySingleton(() => GetProductsUseCase(sl<ProductsRepo>()));

  sl.registerFactory(
    () => ProductsCubit(
      sl<AddProductUseCase>(),
      sl<UpdateProductUseCase>(),
      sl<DeleteProductUseCase>(),
      sl<GetProductsUseCase>(),
    ),
  );
}
