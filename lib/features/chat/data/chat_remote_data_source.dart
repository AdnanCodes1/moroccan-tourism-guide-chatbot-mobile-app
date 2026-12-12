import 'package:dio/dio.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/page_response.dart';
import '../domain/chat_response.dart';
import '../domain/message.dart';

class ChatRemoteDataSource {
  ChatRemoteDataSource(this._dio);

  final Dio _dio;

  Future<ChatResponse> send({
    required String question,
    String? conversationId,
    String? language,
    String? destination,
    String? category,
  }) async {
    final data = <String, dynamic>{'question': question};
    if (conversationId != null) data['conversationId'] = conversationId;
    if (language != null && language.trim().isNotEmpty) {
      data['language'] = language.trim();
    }
    if (destination != null && destination.trim().isNotEmpty) {
      data['destination'] = destination.trim();
    }
    if (category != null && category.trim().isNotEmpty) {
      data['category'] = category.trim();
    }
    final response = await _dio.post<Map<String, dynamic>>(
      '/chat',
      data: data,
      options: longRunningRequestOptions,
    );
    return ChatResponse.fromJson(response.data!);
  }

  Future<PageResponse<Message>> messages({
    required String conversationId,
    required int page,
    int size = 100,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/conversations/$conversationId/messages',
      queryParameters: {'page': page, 'size': size},
    );
    return PageResponse.fromJson(response.data!, Message.fromJson);
  }

  Future<void> sendFeedback({
    required String messageId,
    required String rating,
    String? comment,
  }) async {
    final data = <String, dynamic>{'rating': rating};
    if (comment != null && comment.trim().isNotEmpty) {
      data['comment'] = comment.trim();
    }
    await _dio.post<void>('/messages/$messageId/feedback', data: data);
  }
}
