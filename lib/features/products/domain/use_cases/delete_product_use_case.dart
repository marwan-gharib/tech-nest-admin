import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/features/products/domain/repositories/products_repo.dart';

class DeleteProductUseCase {
  final ProductsRepo _repo;

  DeleteProductUseCase(this._repo);

  Future<Either<Failure, void>> call({required int productId}) async {
    return await _repo.deleteProduct(productId: productId);
  }
}
