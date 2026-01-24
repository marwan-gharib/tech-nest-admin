import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';

class CategoriesModel {
  final int id;
  final String name;
  final String? imgUrl;

  CategoriesModel({required this.id, required this.name, required this.imgUrl});

  factory CategoriesModel.fromJson(Map<String, dynamic> json) {
    return CategoriesModel(
      id: json[ApiKeys.id],
      name: json[ApiKeys.name],
      imgUrl: json[ApiKeys.imgUrl],
    );
  }

  Map<String, dynamic> toJson() {
    return {ApiKeys.id: id, ApiKeys.name: name};
  }

  CategoriesEntity toEntity() {
    return CategoriesEntity(id: id, name: name, imgUrl: imgUrl);
  }
}
