import 'dart:ui';
import 'package:dio/dio.dart';
import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';

class DioInterceptor extends Interceptor {
  final CacheService _cacheService;
  final VoidCallback _onUnAuthorized;

  DioInterceptor({
    required CacheService cacheService,
    required VoidCallback onUnAuthorized,
  }) : _cacheService = cacheService,
       _onUnAuthorized = onUnAuthorized;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[ApiKeys.token] = _cacheService.get(ApiKeys.token);
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _onUnAuthorized();
    }
    super.onError(err, handler);
  }
}
