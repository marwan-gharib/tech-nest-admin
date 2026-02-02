import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/exceptions/server_exception.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/errors/failures/server_failure.dart';
import 'package:tech_nest_admin/core/errors/failures/unknown_failure.dart';
import 'package:tech_nest_admin/core/params/product_params.dart';
import 'package:tech_nest_admin/features/products/data/data_source/products_remote_data_source.dart';
import 'package:tech_nest_admin/features/products/domain/entities/product_entity.dart';
import 'package:tech_nest_admin/features/products/domain/repositories/products_repo.dart';

class ProductsRepoImpl extends ProductsRepo {
  final ProductsRemoteDataSource _dataSource;

  ProductsRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, ProductEntity>> addProduct({
    required ProductParams params,
  }) async {
    try {
      final model = await _dataSource.add(params: params);

      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      log("Add Product Error: $e");
      return Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> updateProduct({
    required ProductParams params,
  }) async {
    try {
      final model = await _dataSource.update(params: params);

      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      log("Get Products Error: $e");
      return Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct({required int productId}) async {
    try {
      await _dataSource.delete(productId: productId);

      return Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    int? categoryId,
  }) async {
    try {
      final models = await _dataSource.get(categoryId: categoryId);

      return Right(models.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure());
    }
  }
}
