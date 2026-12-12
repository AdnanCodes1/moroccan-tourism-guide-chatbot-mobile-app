import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/core/network/auth_interceptor.dart';
import 'package:mo_tourism_chatbot/core/storage/token_storage.dart';

void main() {
  group('AuthInterceptor', () {
    late Dio dio;
    late TokenStorage tokenStorage;
    late _MockAdapter adapter;
    var refreshCount = 0;
    var logoutCount = 0;
    late Future<String> Function() refreshHandler;

    setUp(() {
      refreshCount = 0;
      logoutCount = 0;
      refreshHandler = () async {
        refreshCount++;
        return 'new-token';
      };
      tokenStorage = TokenStorage(_MemorySecureValueStore());
      adapter = _MockAdapter();
      dio = Dio(BaseOptions(baseUrl: 'https://test.invalid/api/v1'))
        ..httpClientAdapter = adapter;
      dio.interceptors.add(
        AuthInterceptor(
          dio: dio,
          tokenStorage: tokenStorage,
          refreshAccessToken: () => refreshHandler(),
          onRefreshFailure: () async {
            logoutCount++;
            await tokenStorage.clear();
          },
        ),
      );
    });

    tearDown(() => dio.close(force: true));

    test('concurrent unauthorized requests share one refresh', () async {
      await tokenStorage.save('old-token');
      var protectedRequests = 0;
      var initialUnauthorizedRequests = 0;
      final bothOriginalRequests = Completer<void>();
      adapter.handler = (options) async {
        if (options.path == '/one' || options.path == '/two') {
          protectedRequests++;
          if (options.headers['Authorization'] == 'Bearer old-token') {
            initialUnauthorizedRequests++;
            if (initialUnauthorizedRequests == 2) {
              bothOriginalRequests.complete();
            }
            await bothOriginalRequests.future;
            return _response(401, {'message': 'expired'});
          }
          return _response(200, {'ok': true});
        }
        return _response(404, <String, Object>{});
      };
      final gate = Completer<void>();
      refreshHandler = () async {
        refreshCount++;
        await gate.future;
        await tokenStorage.save('new-token');
        return 'new-token';
      };

      final first = dio.get<Map<String, dynamic>>('/one');
      final second = dio.get<Map<String, dynamic>>('/two');
      await bothOriginalRequests.future;
      await Future<void>.delayed(const Duration(milliseconds: 10));
      gate.complete();
      final responses = await Future.wait([first, second]);

      expect(refreshCount, 1);
      expect(protectedRequests, 4);
      expect(responses.every((response) => response.statusCode == 200), isTrue);
      expect(logoutCount, 0);
    });

    test('a retried request is not retried again', () async {
      await tokenStorage.save('old-token');
      var requestCount = 0;
      adapter.handler = (options) async {
        requestCount++;
        return _response(401, {'message': 'still unauthorized'});
      };

      await expectLater(
        dio.get<void>('/protected'),
        throwsA(isA<DioException>()),
      );
      expect(requestCount, 2);
      expect(refreshCount, 1);
      expect(logoutCount, 0);
    });

    test('auth endpoints are excluded from refresh', () async {
      await tokenStorage.save('old-token');
      adapter.handler = (options) async =>
          _response(401, {'message': 'unauthorized'});

      for (final path in [
        '/auth/login',
        '/auth/register',
        '/auth/refresh',
        '/auth/logout',
      ]) {
        await expectLater(dio.post<void>(path), throwsA(isA<DioException>()));
      }

      expect(refreshCount, 0);
      expect(logoutCount, 0);
    });

    test(
      'refresh failure clears session and does not retry original request',
      () async {
        await tokenStorage.save('old-token');
        var requestCount = 0;
        adapter.handler = (options) async {
          requestCount++;
          return _response(401, {'message': 'expired'});
        };
        refreshHandler = () async {
          refreshCount++;
          throw StateError('refresh failed');
        };

        await expectLater(
          dio.get<void>('/protected'),
          throwsA(isA<DioException>()),
        );

        expect(requestCount, 1);
        expect(refreshCount, 1);
        expect(logoutCount, 1);
        expect(tokenStorage.token, isNull);
      },
    );
  });
}

ResponseBody _response(int status, Object body) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

class _MockAdapter implements HttpClientAdapter {
  Future<ResponseBody> Function(RequestOptions options)? handler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return handler!(options);
  }

  @override
  void close({bool force = false}) {}
}

class _MemorySecureValueStore implements SecureValueStore {
  final Map<String, String> _values = {};

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async {
    _values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _values.remove(key);
  }
}
