import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';

class SessionRemoteDataSource {
  final ApiConsumer _api;

  SessionRemoteDataSource(this._api);

  Future<void> logout() async {
    await _api.post(Endpoints.logout);
  }
}
