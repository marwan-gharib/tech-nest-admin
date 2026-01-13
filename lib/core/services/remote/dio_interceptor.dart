import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:restart_app/restart_app.dart';
import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/constants/app_consts.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';

class DioInterceptor extends Interceptor {
  final CacheService _cacheService;

  DioInterceptor(this._cacheService);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[ApiKeys.token] = _cacheService.get(ApiKeys.token);
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final bool skipAuth = err.requestOptions.extra[AppConsts.skipAuth] == true
        ? true
        : false;

    if (err.response?.statusCode == 401 && !skipAuth) {
      log("🚨 UNAUTHORIZED DETECTED");
      _cacheService.clear();
      Restart.restartApp(
        notificationTitle: "asxa",
        notificationBody: "awsdxaswdxasiunxas",
      );
    }

    super.onError(err, handler);
  }
}
