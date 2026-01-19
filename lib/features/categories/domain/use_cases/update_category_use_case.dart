import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/features/categories/domain/repositories/categories_repo.dart';

class UpdateCategoryUseCase {
  final CategoriesRepo _repo;

  UpdateCategoryUseCase(this._repo);

  Future<Either<Failure, CategoriesEntity>> call({
    required CategoryParams params,
    required File? categoryImg,
  }) async {
    return await _repo.updateCategory(params: params, categoryImg: categoryImg);
  }
}
