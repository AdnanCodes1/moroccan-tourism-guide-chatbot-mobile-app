import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_dependencies.dart';
import '../../../core/network/page_response.dart';
import '../domain/chat_response.dart';
import '../domain/message.dart';
import 'chat_remote_data_source.dart';

class ChatRepository {
  ChatRepository(this._remote);

  final ChatRemoteDataSource _remote;

  Future<ChatResponse> send({
    required String question,
    String? conversationId,
    String? language,
    String? destination,
    String? category,
  }) => _remote.send(
    question: question,
    conversationId: conversationId,
    language: language,
    destination: destination,
    category: category,
  );

  Future<PageResponse<Message>> messages({
    required String conversationId,
    required int page,
    int size = 100,
  }) =>
      _remote.messages(conversationId: conversationId, page: page, size: size);

  Future<void> sendFeedback({
    required String messageId,
    required String rating,
    String? comment,
  }) => _remote.sendFeedback(
    messageId: messageId,
    rating: rating,
    comment: comment,
  );
}

final chatRepositoryProvider = Provider<ChatRepository>(
  (ref) => ChatRepository(
    ChatRemoteDataSource(ref.watch(appDependenciesProvider).dio),
  ),
);
