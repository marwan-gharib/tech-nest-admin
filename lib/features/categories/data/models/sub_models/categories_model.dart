import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';

class CategoriesModel {
  final int id;
  final String name;

  CategoriesModel({required this.id, required this.name});

  factory CategoriesModel.fromJson(Map<String, dynamic> json) {
    return CategoriesModel(id: json[ApiKeys.id], name: json[ApiKeys.name]);
  }

  Map<String, dynamic> toJson() {
    return {ApiKeys.id: id, ApiKeys.name: name};
  }

  CategoriesEntity toEntity() {
    return CategoriesEntity(id: id, name: name);
  }
}
