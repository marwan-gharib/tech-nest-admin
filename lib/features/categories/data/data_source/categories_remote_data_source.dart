import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';
import 'package:tech_nest_admin/features/categories/data/models/categories_model.dart';

class CategoriesRemoteDataSource {
  final ApiConsumer _api;

  CategoriesRemoteDataSource(this._api);

  Future<CategoriesModel> add({required String categoryName}) async {
    final response = await _api.post(
      Endpoints.categoriesAdd,
      data: {ApiKeys.name: categoryName},
    );

    return CategoriesModel.fromJson(response);
  }

  Future<CategoriesModel> update({required CategoryParams params}) async {
    final response = await _api.patch(
      Endpoints.categoriesUpdate,
      data: {ApiKeys.id: params.id, ApiKeys.name: params.name},
    );

    return CategoriesModel.fromJson(response);
  }

  Future<CategoriesModel> delete({required int categoryId}) async {
    final response = await _api.delete(
      Endpoints.categoriesDelete,
      data: {ApiKeys.id: categoryId},
    );

    return CategoriesModel.fromJson(response);
  }

  Future<List<CategoriesModel>> get() async {
    final List response = await _api.get(Endpoints.categoriesList);

    return response.map((e) => CategoriesModel.fromJson(e)).toList();
  }
}
