import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/features/categories/domain/repositories/categories_repo.dart';

class GetCategoriesUseCase {
  final CategoriesRepo _repo;

  GetCategoriesUseCase(this._repo);

  Future<Either<Failure, List<CategoriesEntity>>> call({
    required String token,
  }) async {
    return await _repo.getCategories(token: token);
  }
}
