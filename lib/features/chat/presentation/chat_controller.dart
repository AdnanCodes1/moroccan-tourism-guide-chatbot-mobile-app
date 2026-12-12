import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/failures.dart';
import '../../auth/presentation/session_controller.dart';
import '../../conversations/data/conversation_repository.dart';
import '../../conversations/presentation/conversation_controller.dart';
import '../data/chat_repository.dart';
import '../domain/chat_bubble.dart';
import '../domain/chat_response.dart';
import '../domain/message.dart';
import '../domain/message_merge.dart';

final chatControllerProvider =
    NotifierProvider.autoDispose<ChatController, ChatState>(ChatController.new);

enum ChatFailureAction { loadLatest, loadEarlier }

class ChatState {
  const ChatState({
    this.userId,
    this.conversationId,
    this.conversationTitle,
    this.bubbles = const [],
    this.isLoadingMessages = false,
    this.isSending = false,
    this.isLoadingEarlier = false,
    this.hasEarlierMessages = false,
    this.oldestLoadedPage = 0,
    this.failure,
    this.failureAction = ChatFailureAction.loadLatest,
    this.retryNeedsConfirmation = false,
    this.failedQuestion,
    this.failedQuestionCreatedAt,
    this.submittedFeedback = const {},
  });

  final String? userId;
  final String? conversationId;
  final String? conversationTitle;
  final List<ChatBubble> bubbles;
  final bool isLoadingMessages;
  final bool isSending;
  final bool isLoadingEarlier;
  final bool hasEarlierMessages;
  final int oldestLoadedPage;
  final AppFailure? failure;
  final ChatFailureAction failureAction;
  final bool retryNeedsConfirmation;
  final String? failedQuestion;
  final DateTime? failedQuestionCreatedAt;
  final Set<String> submittedFeedback;

  ChatState copyWith({
    String? conversationId,
    bool clearConversationId = false,
    String? conversationTitle,
    bool clearConversationTitle = false,
    List<ChatBubble>? bubbles,
    bool? isLoadingMessages,
    bool? isSending,
    bool? isLoadingEarlier,
    bool? hasEarlierMessages,
    int? oldestLoadedPage,
    AppFailure? failure,
    bool clearFailure = false,
    ChatFailureAction? failureAction,
    bool? retryNeedsConfirmation,
    String? failedQuestion,
    bool clearFailedQuestion = false,
    DateTime? failedQuestionCreatedAt,
    bool clearFailedQuestionCreatedAt = false,
    Set<String>? submittedFeedback,
  }) => ChatState(
    userId: userId,
    conversationId: clearConversationId
        ? null
        : conversationId ?? this.conversationId,
    conversationTitle: clearConversationTitle
        ? null
        : conversationTitle ?? this.conversationTitle,
    bubbles: bubbles ?? this.bubbles,
    isLoadingMessages: isLoadingMessages ?? this.isLoadingMessages,
    isSending: isSending ?? this.isSending,
    isLoadingEarlier: isLoadingEarlier ?? this.isLoadingEarlier,
    hasEarlierMessages: hasEarlierMessages ?? this.hasEarlierMessages,
    oldestLoadedPage: oldestLoadedPage ?? this.oldestLoadedPage,
    failure: clearFailure ? null : failure ?? this.failure,
    failureAction: failureAction ?? this.failureAction,
    retryNeedsConfirmation:
        retryNeedsConfirmation ?? this.retryNeedsConfirmation,
    failedQuestion: clearFailedQuestion
        ? null
        : failedQuestion ?? this.failedQuestion,
    failedQuestionCreatedAt: clearFailedQuestionCreatedAt
        ? null
        : failedQuestionCreatedAt ?? this.failedQuestionCreatedAt,
    submittedFeedback: submittedFeedback ?? this.submittedFeedback,
  );
}

class ChatController extends Notifier<ChatState> {
  late ChatRepository _repository;

  @override
  ChatState build() {
    final session = ref.watch(sessionControllerProvider);
    _repository = ref.watch(chatRepositoryProvider);
    return ChatState(userId: session.user?.id);
  }

  void startNewChat() {
    state = ChatState(userId: state.userId);
  }

  void cancelRetryConfirmation() {
    state = state.copyWith(retryNeedsConfirmation: false);
  }

  Future<void> openConversation(String conversationId) async {
    if (state.conversationId == conversationId &&
        state.bubbles.isNotEmpty &&
        !state.isLoadingMessages &&
        state.failure == null) {
      return;
    }
    state = ChatState(
      userId: state.userId,
      conversationId: conversationId,
      isLoadingMessages: true,
    );
    try {
      await _loadLatest(conversationId);
      await _loadConversationTitle(conversationId);
    } on Object catch (error) {
      state = state.copyWith(
        isLoadingMessages: false,
        failure: FailureMapper.from(error),
        failureAction: ChatFailureAction.loadLatest,
      );
    }
  }

  Future<void> send({
    required String question,
    String? language,
    String? destination,
    String? category,
  }) async {
    final cleanQuestion = question.trim();
    if (cleanQuestion.isEmpty ||
        cleanQuestion.length > 4000 ||
        state.isSending) {
      return;
    }
    await _sendQuestion(
      cleanQuestion,
      language: language,
      destination: destination,
      category: category,
    );
  }

  Future<void> retryFailedQuestion({
    String? language,
    String? destination,
    String? category,
  }) async {
    final question = state.failedQuestion;
    final failedAt = state.failedQuestionCreatedAt;
    if (question == null || failedAt == null) return;

    if (state.retryNeedsConfirmation) {
      await _sendQuestion(
        question,
        language: language,
        destination: destination,
        category: category,
      );
      return;
    }

    final conversationId = state.conversationId;
    if (conversationId == null) {
      state = state.copyWith(retryNeedsConfirmation: true);
      return;
    }

    try {
      await _loadLatest(conversationId, clearFailure: false);
      final saved = state.bubbles.any(
        (bubble) =>
            bubble.role == 'USER' &&
            bubble.content == question &&
            bubble.serverId != null &&
            bubble.createdAt.difference(failedAt).abs() <
                const Duration(minutes: 5),
      );
      if (saved) {
        state = state.copyWith(retryNeedsConfirmation: true);
        return;
      }
      await _sendQuestion(
        question,
        language: language,
        destination: destination,
        category: category,
      );
    } on Object catch (error) {
      state = state.copyWith(failure: FailureMapper.from(error));
    }
  }

  Future<void> loadEarlier() async {
    final conversationId = state.conversationId;
    final page = state.oldestLoadedPage - 1;
    if (conversationId == null ||
        !state.hasEarlierMessages ||
        state.isLoadingEarlier ||
        page < 0) {
      return;
    }
    state = state.copyWith(isLoadingEarlier: true, clearFailure: true);
    try {
      final response = await _repository.messages(
        conversationId: conversationId,
        page: page,
      );
      final bubbles = _mergeServerMessages(state.bubbles, response.content);
      state = state.copyWith(
        bubbles: bubbles,
        isLoadingEarlier: false,
        hasEarlierMessages: page > 0,
        oldestLoadedPage: page,
      );
    } on Object catch (error) {
      state = state.copyWith(
        isLoadingEarlier: false,
        failure: FailureMapper.from(error),
        failureAction: ChatFailureAction.loadEarlier,
      );
    }
  }

  Future<bool> submitFeedback({
    required String messageId,
    required String rating,
    String? comment,
  }) async {
    if (state.submittedFeedback.contains(messageId)) return false;
    try {
      await _repository.sendFeedback(
        messageId: messageId,
        rating: rating,
        comment: comment,
      );
      state = state.copyWith(
        submittedFeedback: {...state.submittedFeedback, messageId},
      );
      return true;
    } on Object catch (error) {
      final failure = FailureMapper.from(error);
      if (failure.kind == FailureKind.conflict) {
        state = state.copyWith(
          submittedFeedback: {...state.submittedFeedback, messageId},
        );
        return false;
      }
      rethrow;
    }
  }

  Future<void> _sendQuestion(
    String question, {
    String? language,
    String? destination,
    String? category,
  }) async {
    final localId = 'local-${DateTime.now().microsecondsSinceEpoch}';
    final userBubble = ChatBubble(
      id: localId,
      role: 'USER',
      content: question,
      createdAt: DateTime.now(),
    );
    state = state.copyWith(
      bubbles: [...state.bubbles, userBubble],
      isSending: true,
      clearFailure: true,
      retryNeedsConfirmation: false,
      clearFailedQuestion: true,
      clearFailedQuestionCreatedAt: true,
    );
    late final ChatResponse response;
    try {
      response = await _repository.send(
        question: question,
        conversationId: state.conversationId,
        language: language,
        destination: destination,
        category: category,
      );
    } on Object catch (error) {
      final current = [...state.bubbles];
      final bubbleIndex = current.indexWhere((bubble) => bubble.id == localId);
      if (bubbleIndex >= 0) {
        final bubble = current[bubbleIndex];
        current[bubbleIndex] = bubble.copyWith(isFailed: true);
      }
      state = state.copyWith(
        bubbles: current,
        isSending: false,
        failure: FailureMapper.from(error),
        failureAction: ChatFailureAction.loadLatest,
        retryNeedsConfirmation: false,
        failedQuestion: question,
        failedQuestionCreatedAt: userBubble.createdAt,
      );
      return;
    }

    final answer = ChatBubble(
      id: 'local-answer-${DateTime.now().microsecondsSinceEpoch}',
      role: 'ASSISTANT',
      content: response.answer,
      createdAt: DateTime.now(),
      sources: response.sources,
      isTemporary: true,
    );
    state = state.copyWith(
      conversationId: response.conversationId,
      bubbles: [...state.bubbles, answer],
      isSending: false,
    );
    try {
      await _loadLatest(response.conversationId);
      if (state.conversationTitle == null) {
        await _loadConversationTitle(response.conversationId);
      }
    } on Object catch (error) {
      state = state.copyWith(failure: FailureMapper.from(error));
    }
  }

  /// Renames the active conversation and syncs the history list if loaded.
  Future<void> renameConversation(String title) async {
    final conversationId = state.conversationId;
    if (conversationId == null) return;
    final updated = await ref
        .read(conversationRepositoryProvider)
        .rename(conversationId, title.trim());
    state = state.copyWith(conversationTitle: updated.title);
    if (ref.exists(conversationControllerProvider)) {
      ref.read(conversationControllerProvider.notifier).applyUpdated(updated);
    }
  }

  Future<void> _loadConversationTitle(String conversationId) async {
    try {
      final conversation = await ref
          .read(conversationRepositoryProvider)
          .getById(conversationId);
      if (state.conversationId == conversationId) {
        state = state.copyWith(conversationTitle: conversation.title);
      }
    } on Object catch (_) {
      // Best-effort title lookup; chat remains usable if unavailable.
    }
  }

  Future<void> _loadLatest(
    String conversationId, {
    bool clearFailure = true,
  }) async {
    final firstPage = await _repository.messages(
      conversationId: conversationId,
      page: 0,
    );
    final lastPage = firstPage.totalPages > 0 ? firstPage.totalPages - 1 : 0;
    final latestPage = lastPage == 0
        ? firstPage
        : await _repository.messages(
            conversationId: conversationId,
            page: lastPage,
          );
    final merged = _mergeServerMessages(state.bubbles, latestPage.content);
    state = state.copyWith(
      conversationId: conversationId,
      bubbles: merged,
      isLoadingMessages: false,
      hasEarlierMessages: lastPage > 0,
      oldestLoadedPage: lastPage,
      clearFailure: clearFailure,
      failureAction: ChatFailureAction.loadLatest,
    );
  }

  List<ChatBubble> _mergeServerMessages(
    List<ChatBubble> existing,
    List<Message> incoming,
  ) {
    final serverMessages = <Message>[
      for (final bubble in existing)
        if (bubble.serverId != null)
          Message(
            id: bubble.serverId!,
            conversationId: state.conversationId ?? '',
            role: bubble.role,
            content: bubble.content,
            sources: bubble.sources,
            createdAt: bubble.createdAt,
          ),
      ...incoming,
    ];
    final merged = mergeMessagesById(const [], serverMessages);
    final locals = existing.where((bubble) {
      if (bubble.serverId != null) return false;
      return !incoming.any(
        (message) =>
            message.role == bubble.role &&
            message.content == bubble.content &&
            message.createdAt.difference(bubble.createdAt).abs() <
                const Duration(minutes: 5),
      );
    });
    final combined = [...merged.map(ChatBubble.fromMessage), ...locals]
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return combined;
  }
}
