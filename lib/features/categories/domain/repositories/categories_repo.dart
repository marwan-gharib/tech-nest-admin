import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';

abstract class CategoriesRepo {
  Future<Either<Failure, CategoriesEntity>> addCategory({
    required String categoryName,
    required File categoryImg,
  });

  Future<Either<Failure, CategoriesEntity>> updateCategory({
    required CategoryParams params,
    required File? categoryImg,
  });

  Future<Either<Failure, void>> deleteCategory({required int categoryId});

  Future<Either<Failure, List<CategoriesEntity>>> getCategories();
}
