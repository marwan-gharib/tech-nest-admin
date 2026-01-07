import 'package:tech_nest_admin/core/constants/api_keys.dart';

class CategoryItemModel {
  final int id;
  final String name;

  CategoryItemModel({required this.id, required this.name});

  factory CategoryItemModel.fromJson(Map<String, dynamic> json) {
    return CategoryItemModel(id: json[ApiKeys.id], name: json[ApiKeys.name]);
  }

  Map<String, dynamic> toJson() {
    return {ApiKeys.id: id, ApiKeys.name: name};
  }
}
