import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/params/auth_params.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';
import 'package:tech_nest_admin/features/auth/data/models/auth_admin_model.dart';

class AuthRemoteDataSource {
  final ApiConsumer _api;

  AuthRemoteDataSource(this._api);

  Future<AuthresponseModel> login({required AuthParams params}) async {
    final response = await _api.post(
      Endpoints.login,
      data: {ApiKeys.email: params.email, ApiKeys.pass: params.password},
    );

    return AuthresponseModel.fromJson(response);
  }

  Future<AuthresponseModel> logout({required String token}) async {
    final response = await _api.post(
      Endpoints.logout,
      data: {ApiKeys.token: token},
    );

    return AuthresponseModel.fromJson(response);
  }

  Future<AuthresponseModel> validateToken() async {
    final response = await _api.post(
      Endpoints.validateToken,
      data: {ApiKeys.token: sl<CacheService>().get(ApiKeys.token)},
    );

    return AuthresponseModel.fromJson(response);
  }
}
