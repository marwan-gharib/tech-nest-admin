import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/features/auth/data/models/sub_models/auth_admin_model.dart';

class AuthResponseModel {
  final int status;
  final String message;
  final AuthAdminModel? data;

  AuthResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      status: json[ApiKeys.status],
      message: json[ApiKeys.message],
      data: AuthAdminModel.fromJson(json[ApiKeys.data]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ApiKeys.status: status,
      ApiKeys.message: message,
      ApiKeys.data: data?.toJson(),
    };
  }
}
