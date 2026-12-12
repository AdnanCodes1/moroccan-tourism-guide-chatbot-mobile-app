import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mo_tourism_chatbot/core/l10n/generated/app_localizations.dart';
import 'package:mo_tourism_chatbot/core/l10n/locale_controller.dart';
import 'package:mo_tourism_chatbot/core/network/page_response.dart';
import 'package:mo_tourism_chatbot/features/auth/domain/user.dart';
import 'package:mo_tourism_chatbot/features/auth/presentation/session_controller.dart';
import 'package:mo_tourism_chatbot/features/chat/data/chat_repository.dart';
import 'package:mo_tourism_chatbot/features/chat/domain/chat_response.dart';
import 'package:mo_tourism_chatbot/features/chat/domain/message.dart';
import 'package:mo_tourism_chatbot/features/conversations/data/conversation_repository.dart';
import 'package:mo_tourism_chatbot/features/conversations/domain/conversation.dart';

class TestSessionController extends SessionController {
  @override
  SessionState build() => SessionState(
    isLoading: false,
    user: User(
      id: 'user-id',
      username: 'test-user',
      email: 'test@example.com',
      roles: const ['ROLE_USER'],
      createdAt: DateTime.utc(2026),
    ),
  );
}

class FakeChatRepository implements ChatRepository {
  int sendCount = 0;
  bool failFirstSend = false;

  @override
  Future<ChatResponse> send({
    required String question,
    String? conversationId,
    String? language,
    String? destination,
    String? category,
  }) async {
    sendCount++;
    if (failFirstSend && sendCount == 1) {
      throw StateError('simulated generation error');
    }
    return const ChatResponse(
      conversationId: 'conversation-id',
      answer: 'Ait Benhaddou is a historic ksar.',
      responseTimeMillis: 250,
    );
  }

  @override
  Future<PageResponse<Message>> messages({
    required String conversationId,
    required int page,
    int size = 100,
  }) async => PageResponse<Message>(
    content: const [],
    page: page,
    size: size,
    totalElements: 0,
    totalPages: 0,
    first: true,
    last: true,
  );

  @override
  Future<void> sendFeedback({
    required String messageId,
    required String rating,
    String? comment,
  }) async {}
}

class FakeConversationRepository implements ConversationRepository {
  FakeConversationRepository(this.load);

  final Future<PageResponse<Conversation>> Function(int page) load;

  @override
  Future<PageResponse<Conversation>> list({required int page, int size = 20}) =>
      load(page);

  @override
  Future<Conversation> getById(String id) async =>
      _conversation(id, 'Conversation $id');

  @override
  Future<Conversation> rename(String id, String title) async =>
      _conversation(id, title);

  @override
  Future<void> delete(String id) async {}

  @override
  Future<Conversation> summarize(String id) async =>
      _conversation(id, 'A summary');
}

Conversation _conversation(String id, String title) => Conversation(
  id: id,
  title: title,
  createdAt: DateTime.utc(2026, 1, 1),
  updatedAt: DateTime.utc(2026, 1, 2),
);

PageResponse<Conversation> conversationPage(List<Conversation> items) =>
    PageResponse<Conversation>(
      content: items,
      page: 0,
      size: 20,
      totalElements: items.length,
      totalPages: items.isEmpty ? 0 : 1,
      first: true,
      last: true,
    );

Future<Widget> testApp({
  required Widget home,
  ChatRepository? chatRepository,
  ConversationRepository? conversationRepository,
}) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  final overrides = [
    sessionControllerProvider.overrideWith(TestSessionController.new),
    sharedPreferencesProvider.overrideWithValue(preferences),
    if (chatRepository != null)
      chatRepositoryProvider.overrideWithValue(chatRepository),
    conversationRepositoryProvider.overrideWithValue(
      conversationRepository ??
          FakeConversationRepository((_) async => conversationPage(const [])),
    ),
  ];
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('fr'), Locale('ar')],
      home: home,
    ),
  );
}
