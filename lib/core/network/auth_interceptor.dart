// ignore_for_file: prefer_initializing_formals

import 'dart:async';

import 'package:dio/dio.dart';

import '../storage/token_storage.dart';

typedef RefreshAccessToken = Future<String> Function();
typedef RefreshFailureHandler = Future<void> Function();

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required Dio dio,
    required TokenStorage tokenStorage,
    required RefreshAccessToken refreshAccessToken,
    required RefreshFailureHandler onRefreshFailure,
  }) : _dio = dio,
       _tokenStorage = tokenStorage,
       _refreshAccessToken = refreshAccessToken,
       _onRefreshFailure = onRefreshFailure;

  final Dio _dio;
  final TokenStorage _tokenStorage;
  final RefreshAccessToken _refreshAccessToken;
  final RefreshFailureHandler _onRefreshFailure;
  Future<String>? _refreshFuture;

  static const _retriedKey = 'authRetried';
  static const _skipRefreshKey = 'skipAuthRefresh';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _tokenStorage.token;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    } else {
      options.headers.remove('Authorization');
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        _isExcluded(request.path) ||
        request.extra[_skipRefreshKey] == true ||
        request.extra[_retriedKey] == true) {
      handler.next(err);
      return;
    }

    final currentToken = _tokenStorage.token;
    if (currentToken != null &&
        request.headers['Authorization'] != 'Bearer $currentToken') {
      await _retry(request, currentToken, handler);
      return;
    }

    final refreshFuture = _refreshFuture ??= _runRefresh();
    late final String token;
    try {
      token = await refreshFuture;
    } on Object {
      if (identical(_refreshFuture, refreshFuture)) {
        _refreshFuture = null;
      }
      await _onRefreshFailure();
      handler.next(err);
      return;
    }
    if (identical(_refreshFuture, refreshFuture)) {
      _refreshFuture = null;
    }

    await _retry(request, token, handler);
  }

  Future<void> _retry(
    RequestOptions request,
    String token,
    ErrorInterceptorHandler handler,
  ) async {
    final retryOptions = request.copyWith(
      headers: {...request.headers, 'Authorization': 'Bearer $token'},
      extra: {...request.extra, _retriedKey: true},
    );
    try {
      handler.resolve(await _dio.fetch<dynamic>(retryOptions));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<String> _runRefresh() => _refreshAccessToken();

  bool _isExcluded(String path) {
    final normalized = path.startsWith('/') ? path : '/$path';
    return const {
      '/auth/login',
      '/auth/register',
      '/auth/refresh',
      '/auth/logout',
      '/api/v1/auth/login',
      '/api/v1/auth/register',
      '/api/v1/auth/refresh',
      '/api/v1/auth/logout',
    }.contains(normalized);
  }
}
