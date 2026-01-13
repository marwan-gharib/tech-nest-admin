import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/features/categories/domain/repositories/categories_repo.dart';

class DeleteCategoryUseCase {
  final CategoriesRepo _repo;

  DeleteCategoryUseCase(this._repo);

  Future<Either<Failure, void>> call({required int categoryId}) async {
    return await _repo.deleteCategory(categoryId: categoryId);
  }
}
