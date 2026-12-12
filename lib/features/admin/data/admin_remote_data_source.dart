import 'package:dio/dio.dart';

import '../../../core/network/page_response.dart';
import '../../chat/domain/message.dart';
import '../domain/admin_models.dart';

Map<String, Object> _optionalParam(String key, Object? value) =>
    value == null ? const {} : {key: value};

String? _trimmed(String? value) {
  final result = value?.trim();
  return result == null || result.isEmpty ? null : result;
}

class AdminRemoteDataSource {
  AdminRemoteDataSource(this._dio);

  final Dio _dio;

  Future<AdminDashboard> dashboard() async {
    final response = await _dio.get<Map<String, dynamic>>('/admin/dashboard');
    return AdminDashboard.fromJson(response.data!);
  }

  Future<PageResponse<AdminUser>> users({
    String? query,
    String? role,
    bool? enabled,
    required int page,
    int size = 20,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/admin/users',
      queryParameters: {
        ..._optionalParam('query', _trimmed(query)),
        ..._optionalParam('role', role),
        ..._optionalParam('enabled', enabled),
        'page': page,
        'size': size,
      },
    );
    return PageResponse.fromJson(response.data!, AdminUser.fromJson);
  }

  Future<AdminUser> user(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/admin/users/${Uri.encodeComponent(id)}',
    );
    return AdminUser.fromJson(response.data!);
  }

  Future<AdminUser> setUserEnabled(String id, bool enabled) async {
    final response = await _dio.patch<Map<String, dynamic>>(
      '/admin/users/${Uri.encodeComponent(id)}/status',
      data: {'enabled': enabled},
    );
    return AdminUser.fromJson(response.data!);
  }

  Future<AdminUser> setUserRoles(String id, List<String> roles) async {
    final response = await _dio.patch<Map<String, dynamic>>(
      '/admin/users/${Uri.encodeComponent(id)}/roles',
      data: {'roles': roles},
    );
    return AdminUser.fromJson(response.data!);
  }

  Future<PageResponse<AdminConversation>> conversations({
    String? query,
    String? userId,
    DateTime? from,
    DateTime? to,
    required int page,
    int size = 20,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/admin/conversations',
      queryParameters: {
        ..._optionalParam('query', _trimmed(query)),
        ..._optionalParam('userId', _trimmed(userId)),
        ..._optionalParam('from', from?.toIso8601String()),
        ..._optionalParam('to', to?.toIso8601String()),
        'page': page,
        'size': size,
      },
    );
    return PageResponse.fromJson(response.data!, AdminConversation.fromJson);
  }

  Future<PageResponse<Message>> conversationMessages(
    String conversationId, {
    required int page,
    int size = 20,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/admin/conversations/${Uri.encodeComponent(conversationId)}/messages',
      queryParameters: {'page': page, 'size': size},
    );
    return PageResponse.fromJson(response.data!, Message.fromJson);
  }

  Future<PageResponse<AdminFeedback>> feedback({
    required int page,
    int size = 20,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/admin/feedback',
      queryParameters: {'page': page, 'size': size},
    );
    return PageResponse.fromJson(response.data!, AdminFeedback.fromJson);
  }

  Future<AdminAnalytics> analytics() async {
    final response = await _dio.get<Map<String, dynamic>>('/admin/analytics');
    return AdminAnalytics.fromJson(response.data!);
  }

  Future<AdminSettings> settings() async {
    final response = await _dio.get<Map<String, dynamic>>('/admin/settings');
    return AdminSettings.fromJson(response.data!);
  }

  Future<PageResponse<AdminDocument>> documents({
    String? query,
    String? destination,
    String? language,
    String? category,
    required int page,
    int size = 20,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/admin/documents',
      queryParameters: {
        ..._optionalParam('query', _trimmed(query)),
        ..._optionalParam('destination', _trimmed(destination)),
        ..._optionalParam('language', _trimmed(language)),
        ..._optionalParam('category', _trimmed(category)),
        'page': page,
        'size': size,
      },
    );
    return PageResponse.fromJson(response.data!, AdminDocument.fromJson);
  }

  Future<int> reindexDocument(String id) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/admin/documents/${Uri.encodeComponent(id)}/reindex',
    );
    return (response.data!['indexedChunks'] as num).toInt();
  }

  Future<void> deleteDocument(String id) =>
      _dio.delete<void>('/admin/documents/${Uri.encodeComponent(id)}');

  Future<PageResponse<IngestionJob>> ingestionJobs({
    required int page,
    int size = 20,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/admin/ingestion',
      queryParameters: {'page': page, 'size': size},
    );
    return PageResponse.fromJson(response.data!, IngestionJob.fromJson);
  }

  Future<IngestionJob> ingestionJob(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/admin/ingestion/${Uri.encodeComponent(id)}',
    );
    return IngestionJob.fromJson(response.data!);
  }

  Future<IngestionJob> uploadIngestion(
    String path, {
    required String fileName,
    required ProgressCallback onSendProgress,
  }) async {
    final form = FormData.fromMap({
      'file': await MultipartFile.fromFile(path, filename: fileName),
    });
    final response = await _dio.post<Map<String, dynamic>>(
      '/admin/ingestion',
      data: form,
      options: Options(contentType: 'multipart/form-data'),
      onSendProgress: onSendProgress,
    );
    return IngestionJob.fromJson(response.data!);
  }
}
