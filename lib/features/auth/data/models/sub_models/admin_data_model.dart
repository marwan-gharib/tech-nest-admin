import 'package:tech_nest_admin/core/constants/api_keys.dart';

class AdminDataModel {
  final int id;
  final String name;
  final String email;
  final String role;
  final String token;

  AdminDataModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.token,
  });

  factory AdminDataModel.fromJson(Map<String, dynamic> json) {
    return AdminDataModel(
      id: json[ApiKeys.id],
      name: json[ApiKeys.name],
      email: json[ApiKeys.email],
      role: json[ApiKeys.role],
      token: json[ApiKeys.token],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ApiKeys.id: id,
      ApiKeys.name: name,
      ApiKeys.email: email,
      ApiKeys.role: role,
      ApiKeys.token: token,
    };
  }
}
