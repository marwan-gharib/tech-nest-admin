import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/features/categories/data/models/sub_models/category_item_model.dart';

class CategoryModel {
  final int status;
  final String message;
  final List<CategoryItemModel>? data;

  CategoryModel({required this.status, required this.message, this.data});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      status: json[ApiKeys.status],
      message: json[ApiKeys.message],
      data: [
        for (Map<String, dynamic> item in json[ApiKeys.data])
          CategoryItemModel.fromJson(item),
      ],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ApiKeys.status: status,
      ApiKeys.message: message,
      ApiKeys.data: [for (CategoryItemModel item in data!) item.toJson()],
    };
  }
}
