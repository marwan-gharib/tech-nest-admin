import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/features/categories/data/models/sub_models/categories_model.dart';

class CategoriesResponseModel {
  final int status;
  final String message;
  final List<CategoriesModel>? data;

  CategoriesResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory CategoriesResponseModel.fromJson(Map<String, dynamic> json) {
    return CategoriesResponseModel(
      status: json[ApiKeys.status],
      message: json[ApiKeys.message],
      data: (json[ApiKeys.data] as List)
          .map((category) => CategoriesModel.fromJson(category))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ApiKeys.status: status,
      ApiKeys.message: message,
      ApiKeys.data: data?.map((category) => category.toJson()).toList(),
    };
  }
}
