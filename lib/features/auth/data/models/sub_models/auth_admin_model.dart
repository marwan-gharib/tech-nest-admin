import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/features/auth/domain/entities/auth_admin_entity.dart';

class AuthAdminModel {
  final int id;
  final String name;
  final String email;
  final String role;
  final String token;

  AuthAdminModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.token,
  });

  factory AuthAdminModel.fromJson(Map<String, dynamic> json) {
    return AuthAdminModel(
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

  AuthAdminEntity toEntity() {
    return AuthAdminEntity(id: id, name: name, email: email, token: token);
  }
}
