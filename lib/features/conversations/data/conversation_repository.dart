import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_dependencies.dart';
import '../../../core/network/page_response.dart';
import '../domain/conversation.dart';
import 'conversation_remote_data_source.dart';

class ConversationRepository {
  ConversationRepository(this._remote);

  final ConversationRemoteDataSource _remote;

  Future<PageResponse<Conversation>> list({required int page, int size = 20}) =>
      _remote.list(page: page, size: size);

  Future<Conversation> getById(String id) => _remote.getById(id);

  Future<Conversation> rename(String id, String title) =>
      _remote.rename(id, title);

  Future<void> delete(String id) => _remote.delete(id);

  Future<Conversation> summarize(String id) => _remote.summarize(id);
}

final conversationRepositoryProvider = Provider<ConversationRepository>(
  (ref) => ConversationRepository(
    ConversationRemoteDataSource(ref.watch(appDependenciesProvider).dio),
  ),
);
