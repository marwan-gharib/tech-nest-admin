import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/features/auth/data/models/sub_models/admin_data_model.dart';
import 'package:tech_nest_admin/features/auth/domain/entities/auth_admin_entity.dart';

class AuthAdminModel {
  final int statusCode;
  final String message;
  final AdminDataModel? data;

  AuthAdminModel({required this.statusCode, required this.message, this.data});

  factory AuthAdminModel.fromJson(Map<String, dynamic> json) {
    return AuthAdminModel(
      statusCode: json[ApiKeys.status],
      message: json[ApiKeys.message],
      data: AdminDataModel.fromJson(json[ApiKeys.data]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ApiKeys.status: statusCode,
      ApiKeys.message: message,
      ApiKeys.data: data?.toJson(),
    };
  }

  AuthAdminEntity toEntity() {
    return AuthAdminEntity(
      id: data!.id,
      name: data!.name,
      email: data!.email,
      token: data!.token,
    );
  }
}
