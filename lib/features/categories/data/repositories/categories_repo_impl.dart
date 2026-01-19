import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/exceptions/server_exception.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/errors/failures/server_failure.dart';
import 'package:tech_nest_admin/core/errors/failures/unknown_failure.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/features/categories/data/data_source/categories_remote_data_source.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/features/categories/domain/repositories/categories_repo.dart';

class CategoriesRepoImpl extends CategoriesRepo {
  final CategoriesRemoteDataSource _dataSource;

  CategoriesRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, CategoriesEntity>> addCategory({
    required String categoryName,
    required File categoryImg,
  }) async {
    try {
      final model = await _dataSource.add(
        categoryName: categoryName,
        categoryImg: categoryImg,
      );

      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCategory({
    required int categoryId,
  }) async {
    try {
      await _dataSource.delete(categoryId: categoryId);

      return Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CategoriesEntity>>> getCategories() async {
    try {
      final model = await _dataSource.get();

      return Right(model.map((e) => e.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, CategoriesEntity>> updateCategory({
    required CategoryParams params,
    required File? categoryImg,
  }) async {
    try {
      final model = await _dataSource.update(
        params: params,
        categoryImg: categoryImg,
      );

      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
