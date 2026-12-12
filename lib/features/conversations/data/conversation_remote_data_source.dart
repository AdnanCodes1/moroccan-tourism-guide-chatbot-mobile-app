import 'package:dio/dio.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/page_response.dart';
import '../domain/conversation.dart';

class ConversationRemoteDataSource {
  ConversationRemoteDataSource(this._dio);

  final Dio _dio;

  Future<PageResponse<Conversation>> list({
    required int page,
    int size = 20,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/conversations',
      queryParameters: {'page': page, 'size': size},
    );
    return PageResponse.fromJson(response.data!, Conversation.fromJson);
  }

  Future<Conversation> getById(String id) async {
    final response = await _dio.get<Map<String, dynamic>>('/conversations/$id');
    return Conversation.fromJson(response.data!);
  }

  Future<Conversation> rename(String id, String title) async {
    final response = await _dio.patch<Map<String, dynamic>>(
      '/conversations/$id',
      data: {'title': title},
    );
    return Conversation.fromJson(response.data!);
  }

  Future<void> delete(String id) => _dio.delete<void>('/conversations/$id');

  Future<Conversation> summarize(String id) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/conversations/$id/summary',
      options: longRunningRequestOptions,
    );
    return Conversation.fromJson(response.data!);
  }
}
