import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/params/product_params.dart';
import 'package:tech_nest_admin/features/products/domain/entities/product_entity.dart';
import 'package:tech_nest_admin/features/products/domain/use_cases/add_product_use_case.dart';
import 'package:tech_nest_admin/features/products/domain/use_cases/delete_product_use_case.dart';
import 'package:tech_nest_admin/features/products/domain/use_cases/get_products_use_case.dart';
import 'package:tech_nest_admin/features/products/domain/use_cases/update_product_use_case.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final AddProductUseCase _addProductUseCase;
  final UpdateProductUseCase _updateProductUseCase;
  final DeleteProductUseCase _deleteProductUseCase;
  final GetProductsUseCase _getProductsUseCase;

  ProductsCubit(
    this._addProductUseCase,
    this._updateProductUseCase,
    this._deleteProductUseCase,
    this._getProductsUseCase,
  ) : super(ProductsInitial());

  Future<void> addProduct({required ProductParams params}) async {
    final currentState = state;
    if (currentState is! ProductsLoaded) return;

    final res = await _addProductUseCase.call(params: params);

    res.fold((failure) => emit(ProductsFailed(message: failure.message)), (
      newProduct,
    ) {
      final updatedList = List<ProductEntity>.from(currentState.products)
        ..add(newProduct);

      emit(ProductsLoaded(products: updatedList));
    });
  }

  Future<void> updateProduct({required ProductParams params}) async {
    final currentState = state;
    if (currentState is! ProductsLoaded) return;

    final res = await _updateProductUseCase.call(params: params);

    res.fold((failure) => emit(ProductsFailed(message: failure.message)), (
      newProduct,
    ) {
      final updatedList = currentState.products
          .map((product) => product.id == newProduct.id ? newProduct : product)
          .toList();

      emit(ProductsLoaded(products: updatedList));
    });
  }

  Future<void> deleteProduct({required int productId}) async {
    final currentState = state;
    if (currentState is! ProductsLoaded) return;

    final res = await _deleteProductUseCase.call(productId: productId);

    res.fold((failure) => emit(ProductsFailed(message: failure.message)), (_) {
      final updatedList = currentState.products
          .where((product) => product.id != productId)
          .toList();

      emit(DeletingProductSuccess());
      emit(ProductsLoaded(products: updatedList));
    });
  }

  Future<void> fetchProduct({int? categoryId}) async {
    emit(ProductsLoading());
    final res = await _getProductsUseCase.call(categoryId: categoryId);

    res.fold(
      (failure) => emit(ProductsFailed(message: failure.message)),
      (products) => emit(ProductsLoaded(products: products)),
    );
  }
}
