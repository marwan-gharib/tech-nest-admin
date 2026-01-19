import 'dart:io';
import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';
import 'package:tech_nest_admin/core/utils/functions/upload_img_to_api.dart';
import 'package:tech_nest_admin/features/categories/data/models/categories_model.dart';

class CategoriesRemoteDataSource {
  final ApiConsumer _api;

  CategoriesRemoteDataSource(this._api);

  Future<CategoriesModel> add({
    required String categoryName,
    required File categoryImg,
  }) async {
    final response = await _api.post(
      Endpoints.categoriesAdd,
      isFormData: true,
      data: {
        ApiKeys.name: categoryName,
        ApiKeys.image: await uploadImageToAPI(categoryImg),
      },
    );

    return CategoriesModel.fromJson(response[ApiKeys.data]);
  }

  Future<CategoriesModel> update({
    required CategoryParams params,
    required File? categoryImg,
  }) async {
    final response = await _api.patch(
      Endpoints.categoriesUpdate,
      isFormData: true,
      data: {
        ApiKeys.id: params.id,
        ApiKeys.name: params.name,
        ApiKeys.image: categoryImg != null
            ? await uploadImageToAPI(categoryImg)
            : null,
      },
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
