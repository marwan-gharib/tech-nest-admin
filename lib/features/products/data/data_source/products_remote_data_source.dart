import 'dart:developer';
import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/params/product_params.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';
import 'package:tech_nest_admin/core/utils/functions/upload_img_to_api.dart';
import 'package:tech_nest_admin/features/products/data/models/product_model.dart';

class ProductsRemoteDataSource {
  final ApiConsumer _api;

  ProductsRemoteDataSource(this._api);

  Future<ProductModel> add({required ProductParams params}) async {
    log(params.image!.path);

    final Map<String, dynamic> response = await _api.post(
      Endpoints.productsAdd,
      isFormData: true,
      data: {
        ApiKeys.name: params.name,
        ApiKeys.description: params.description,
        ApiKeys.price: params.price,
        ApiKeys.stock: params.stock,
        ApiKeys.categoryID: params.categoryId,
        if (params.image != null)
          ApiKeys.image: await uploadImageToAPI(params.image!),
      },
    );

    log(response.toString());

    return ProductModel.fromJson(response[ApiKeys.data]);
  }

  Future<ProductModel> update({required ProductParams params}) async {
    final data = {
      ApiKeys.id: params.id,
      ApiKeys.name: params.name,
      ApiKeys.description: params.description,
      ApiKeys.price: params.price,
      ApiKeys.stock: params.stock,
      ApiKeys.categoryID: params.categoryId,
    };

    if (params.image != null) {
      data[ApiKeys.image] = await uploadImageToAPI(params.image!);
    }

    final Map<String, dynamic> response = await _api.post(
      Endpoints.productsUpdate,
      isFormData: true,
      data: data,
    );

    return ProductModel.fromJson(response[ApiKeys.data]);
  }

  Future<void> delete({required int productId}) async {
    await _api.delete(Endpoints.productsDelete, data: {ApiKeys.id: productId});
  }

  Future<List<ProductModel>> get({int? categoryId}) async {
    final response = await _api.get(
      Endpoints.productsList,
      data: categoryId != null ? {ApiKeys.categoryID: categoryId} : null,
    );

    final list = response[ApiKeys.data] as List;

    return list.map((product) => ProductModel.fromJson(product)).toList();
  }
}
