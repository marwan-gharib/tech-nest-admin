import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';

abstract class CategoriesRepo {
  Future<Either<Failure, void>> addCategory({required CategoryParams params});

  Future<Either<Failure, void>> updateCategory({
    required CategoryParams params,
  });

  Future<Either<Failure, void>> deleteCategory({
    required CategoryParams params,
  });

  Future<Either<Failure, List<CategoriesEntity>>> getCategories({
    required String token,
  });
}
