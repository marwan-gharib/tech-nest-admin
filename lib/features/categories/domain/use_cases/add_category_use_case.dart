import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/features/categories/domain/repositories/categories_repo.dart';

class AddCategoryUseCase {
  final CategoriesRepo _repo;

  AddCategoryUseCase(this._repo);

  Future<Either<Failure, CategoriesEntity>> call({
    required String categoryName,
    required File categoryImg,
  }) async {
    return await _repo.addCategory(
      categoryName: categoryName,
      categoryImg: categoryImg,
    );
  }
}
