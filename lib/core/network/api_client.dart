import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import '../storage/token_storage.dart';
import 'auth_interceptor.dart';

final longRunningRequestOptions = Options(
  receiveTimeout: Duration(seconds: 120),
);

Dio createDioClient({
  required PersistCookieJar cookieJar,
  required TokenStorage tokenStorage,
  required RefreshAccessToken refreshAccessToken,
  required RefreshFailureHandler onRefreshFailure,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: '${AppConfig.baseUrl}${AppConfig.apiPrefix}',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: const {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.add(CookieManager(cookieJar));
  if (kDebugMode) {
    dio.interceptors.add(_SafeLogInterceptor());
  }
  dio.interceptors.add(
    AuthInterceptor(
      dio: dio,
      tokenStorage: tokenStorage,
      refreshAccessToken: refreshAccessToken,
      onRefreshFailure: onRefreshFailure,
    ),
  );
  return dio;
}

class _SafeLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    debugPrint('HTTP ${options.method} ${options.uri.path}');
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    debugPrint(
      'HTTP ${response.statusCode} ${response.requestOptions.uri.path}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint(
      'HTTP error ${err.response?.statusCode ?? 'network'} '
      '${err.requestOptions.uri.path}',
    );
    handler.next(err);
  }
}
