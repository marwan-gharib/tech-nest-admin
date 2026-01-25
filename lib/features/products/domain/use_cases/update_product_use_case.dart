import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/product_params.dart';
import 'package:tech_nest_admin/features/products/domain/entities/product_entity.dart';
import 'package:tech_nest_admin/features/products/domain/repositories/products_repo.dart';

class UpdateProductUseCase {
  final ProductsRepo _repo;

  UpdateProductUseCase(this._repo);

  Future<Either<Failure, ProductEntity>> call({
    required ProductParams params,
  }) async {
    return await _repo.updateProduct(params: params);
  }
}
