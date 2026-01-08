import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/features/auth/data/models/sub_models/admin_data_model.dart';

class AuthresponseModel {
  final int statusCode;
  final String message;
  final AdminModel? data;

  AuthresponseModel({
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory AuthresponseModel.fromJson(Map<String, dynamic> json) {
    return AuthresponseModel(
      statusCode: json[ApiKeys.status],
      message: json[ApiKeys.message],
      data: AdminModel.fromJson(json[ApiKeys.data]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ApiKeys.status: statusCode,
      ApiKeys.message: message,
      ApiKeys.data: data?.toJson(),
    };
  }
}
