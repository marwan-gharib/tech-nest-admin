import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';
import 'package:tech_nest_admin/features/categories/data/models/category_model.dart';

class CategoriesRemoteDataSource {
  final ApiConsumer _api;

  CategoriesRemoteDataSource(this._api);

  Future<CategoryModel> add(CategoryParams params) async {
    final response = await _api.post(
      Endpoints.categoriesAdd,
      data: {ApiKeys.token: params.token, ApiKeys.name: params.name},
    );

    return CategoryModel.fromJson(response);
  }

  Future<CategoryModel> update(CategoryParams params) async {
    final response = await _api.patch(
      Endpoints.categoriesUpdate,
      data: {
        ApiKeys.id: params.id,
        ApiKeys.name: params.name,
        ApiKeys.token: params.token,
      },
    );

    return CategoryModel.fromJson(response);
  }

  Future<CategoryModel> delete(CategoryParams params) async {
    final response = await _api.delete(
      Endpoints.categoriesDelete,
      data: {ApiKeys.id: params.id, ApiKeys.token: params.token},
    );

    return CategoryModel.fromJson(response);
  }

  Future<CategoryModel> get(String token) async {
    final response = await _api.get(
      Endpoints.categoriesList,
      data: {ApiKeys.token: token},
    );

    return CategoryModel.fromJson(response);
  }
}
