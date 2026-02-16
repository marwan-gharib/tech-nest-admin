import 'package:dartz/dartz.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
import 'package:tech_nest_admin/core/params/product_params.dart';
import 'package:tech_nest_admin/features/products/domain/entities/product_entity.dart';

abstract class ProductsRepo {
  Future<Either<Failure, ProductEntity>> addProduct({
    required ProductParams params,
  });
  Future<Either<Failure, ProductEntity>> updateProduct({
    required ProductParams params,
  });
  Future<Either<Failure, void>> deleteProduct({required int productId});
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    int? categoryId,
    int page,
  });
}
