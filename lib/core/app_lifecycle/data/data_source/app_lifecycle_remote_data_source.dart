import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/services/remote/api_consumer.dart';

class AppLifecycleRemoteDataSource {
  final ApiConsumer _api;

  AppLifecycleRemoteDataSource(this._api);

  Future<void> logout() async {
    await _api.post(Endpoints.logout);
  }
}
