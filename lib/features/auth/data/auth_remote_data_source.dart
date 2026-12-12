import 'package:dio/dio.dart';

import '../../../core/storage/token_storage.dart';
import '../domain/auth_response.dart';
import '../domain/user.dart';

class AuthRemoteDataSource {
  AuthRemoteDataSource(this._dio, this._tokenStorage);

  final Dio _dio;
  final TokenStorage _tokenStorage;

  Future<AuthResponse> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/auth/login',
      data: {'usernameOrEmail': usernameOrEmail, 'password': password},
    );
    final auth = AuthResponse.fromJson(response.data!);
    await _tokenStorage.save(auth.accessToken);
    return auth;
  }

  Future<AuthResponse> register({
    required String username,
    required String email,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/auth/register',
      data: {'username': username, 'email': email, 'password': password},
    );
    final auth = AuthResponse.fromJson(response.data!);
    await _tokenStorage.save(auth.accessToken);
    return auth;
  }

  Future<User> currentUser() async {
    final response = await _dio.get<Map<String, dynamic>>('/auth/me');
    return User.fromJson(response.data!);
  }

  Future<String> refreshAccessToken() async {
    final csrfResponse = await _dio.get<Map<String, dynamic>>(
      '/auth/csrf',
      options: Options(extra: const {'skipAuthRefresh': true}),
    );
    final csrfToken = csrfResponse.data?['token'];
    if (csrfToken is! String || csrfToken.isEmpty) {
      throw const FormatException('CSRF token missing from response.');
    }

    final response = await _dio.post<Map<String, dynamic>>(
      '/auth/refresh',
      options: Options(
        headers: {'X-XSRF-TOKEN': csrfToken},
        extra: const {'skipAuthRefresh': true},
      ),
    );
    final auth = AuthResponse.fromJson(response.data!);
    await _tokenStorage.save(auth.accessToken);
    return auth.accessToken;
  }

  Future<void> logout() async {
    final csrfResponse = await _dio.get<Map<String, dynamic>>(
      '/auth/csrf',
      options: Options(extra: const {'skipAuthRefresh': true}),
    );
    final csrfToken = csrfResponse.data?['token'];
    if (csrfToken is! String || csrfToken.isEmpty) {
      throw const FormatException('CSRF token missing from response.');
    }
    await _dio.post<void>(
      '/auth/logout',
      options: Options(
        headers: {'X-XSRF-TOKEN': csrfToken},
        extra: const {'skipAuthRefresh': true},
      ),
    );
  }
}
