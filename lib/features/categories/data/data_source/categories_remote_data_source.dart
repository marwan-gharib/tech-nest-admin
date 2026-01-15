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
      isFormData: true,
    );

    return CategoriesModel.fromJson(response[ApiKeys.data]);
  }

  Future<CategoriesModel> update({required CategoryParams params}) async {
    final response = await _api.patch(
      Endpoints.categoriesUpdate,
      data: {ApiKeys.id: params.id, ApiKeys.name: params.name},
      isFormData: true,
    );

    return CategoriesModel.fromJson(response[ApiKeys.data]);
  }

  Future<void> delete({required int categoryId}) async {
    await _api.delete(
      Endpoints.categoriesDelete,
      data: {ApiKeys.id: categoryId},
    );
  }

  Future<List<CategoriesModel>> get() async {
    final response = await _api.get(Endpoints.categoriesList);

    final List list = response[ApiKeys.data] as List;

    return list.map((e) => CategoriesModel.fromJson(e)).toList();
  }
}
