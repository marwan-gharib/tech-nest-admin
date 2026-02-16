import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/features/products/domain/entities/product_entity.dart';
import 'package:tech_nest_admin/features/products/domain/repositories/products_repo.dart';

class GetProductsUseCase {
  final ProductsRepo _repo;

  GetProductsUseCase(this._repo);

  Future<Either<Failure, List<ProductEntity>>> call({
    int? categoryId,
    int page = 1,
  }) async {
    return await _repo.getProducts(categoryId: categoryId, page: page);
  }
}
