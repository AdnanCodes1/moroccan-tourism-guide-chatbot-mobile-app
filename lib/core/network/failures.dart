import 'package:dio/dio.dart';

enum FailureKind {
  validation,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  network,
  timeout,
  server,
  unknown,
}

class AppFailure implements Exception {
  const AppFailure(this.kind, {this.message, this.statusCode});

  final FailureKind kind;
  final String? message;
  final int? statusCode;
}

class FailureMapper {
  static AppFailure from(Object error) {
    if (error is AppFailure) return error;
    if (error is DioException) {
      final status = error.response?.statusCode;
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return const AppFailure(FailureKind.timeout);
      }
      if (status != null) {
        final body = error.response?.data;
        final message =
            body is Map<String, dynamic> && body['message'] is String
            ? body['message'] as String
            : null;
        final kind = switch (status) {
          400 => FailureKind.validation,
          401 => FailureKind.unauthorized,
          403 => FailureKind.forbidden,
          404 => FailureKind.notFound,
          409 => FailureKind.conflict,
          429 || >= 500 => FailureKind.server,
          _ => FailureKind.unknown,
        };
        return AppFailure(kind, message: message, statusCode: status);
      }
      return const AppFailure(FailureKind.network);
    }
    return const AppFailure(FailureKind.unknown);
  }
}
