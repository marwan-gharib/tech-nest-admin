import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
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

  XFile? productPicture;

  int _currentPage = 1;
  bool _hasReachedMax = false;

  ProductsCubit(
    this._addProductUseCase,
    this._updateProductUseCase,
    this._deleteProductUseCase,
    this._getProductsUseCase,
  ) : super(const ProductsInitial());

  Future<void> addProduct({
    required String name,
    required String description,
    required double price,
    required int stock,
    required int categoryId,
  }) async {
    final currentState = state;
    if (currentState is! ProductsLoaded) {
      emit(const ProductsFailed(message: "Failed to add product."));
      return;
    }

    if (productPicture == null) {
      emit(const ProductsFailed(message: "Please select an image"));
      emit(ProductsLoaded(products: currentState.products));
      return;
    }

    final res = await _addProductUseCase.call(
      params: ProductParams(
        name: name,
        description: description,
        price: price,
        stock: stock,
        categoryId: categoryId,
        image: File(productPicture!.path),
      ),
    );

    res.fold((failure) => emit(ProductsFailed(message: failure.message)), (
      newProduct,
    ) {
      final updatedList = List<ProductEntity>.from(currentState.products)
        ..add(newProduct);

      emit(ProductsLoaded(products: updatedList));
    });
  }

  Future<void> updateProduct({
    required int id,
    required String name,
    required String description,
    required double price,
    required int stock,
    required int categoryId,
  }) async {
    final currentState = state;
    if (currentState is! ProductsLoaded) {
      emit(const ProductsFailed(message: "Failed to update product."));
      return;
    }

    final res = await _updateProductUseCase.call(
      params: ProductParams(
        id: id,
        name: name,
        description: description,
        price: price,
        stock: stock,
        categoryId: categoryId,
        image: productPicture != null ? File(productPicture!.path) : null,
      ),
    );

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
    if (currentState is! ProductsLoaded) {
      emit(const ProductsFailed(message: "Failed to delete product."));
      return;
    }

    final res = await _deleteProductUseCase.call(productId: productId);

    res.fold((failure) => emit(ProductsFailed(message: failure.message)), (_) {
      final updatedList = currentState.products
          .where((product) => product.id != productId)
          .toList();

      emit(const DeletingProductSuccess());
      emit(ProductsLoaded(products: updatedList));
    });
  }

  Future<void> fetchProducts({int? categoryId, bool loadMore = false}) async {
    if (!loadMore) {
      _currentPage = 1;
      _hasReachedMax = false;
    }

    if (!loadMore) emit(const ProductsLoading());

    if (_hasReachedMax && loadMore) return;

    if (loadMore) {
      final currentState = state;
      if (currentState is ProductsLoaded) {
        emit(currentState.copyWith(isLoadingMore: true));
      }
      _currentPage++;
    }

    final res = await _getProductsUseCase.call(
      categoryId: categoryId,
      page: _currentPage,
    );

    res.fold((failure) => emit(ProductsFailed(message: failure.message)), (
      newProducts,
    ) {
      _hasReachedMax = newProducts.isEmpty;

      final currentState = state;

      if (currentState is ProductsLoaded) {
        emit(
          currentState.copyWith(
            products: [...currentState.products, ...newProducts],
            isLoadingMore: false,
            hasReachedMax: _hasReachedMax,
          ),
        );
      } else {
        emit(
          ProductsLoaded(products: newProducts, hasReachedMax: _hasReachedMax),
        );
      }
    });
  }
}
