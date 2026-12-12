import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/failures.dart';
import '../../../core/network/page_response.dart';
import '../../auth/presentation/session_controller.dart';
import '../data/conversation_repository.dart';
import '../domain/conversation.dart';

final conversationControllerProvider =
    NotifierProvider.autoDispose<ConversationController, ConversationState>(
      ConversationController.new,
    );

class ConversationState {
  const ConversationState({
    this.userId,
    this.conversations = const [],
    this.page = 0,
    this.totalPages = 0,
    this.failedPage,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.failure,
  });

  final String? userId;
  final List<Conversation> conversations;
  final int page;
  final int totalPages;
  final int? failedPage;
  final bool isLoading;
  final bool isLoadingMore;
  final AppFailure? failure;
  bool get hasMore => page + 1 < totalPages;

  ConversationState copyWith({
    List<Conversation>? conversations,
    int? page,
    int? totalPages,
    int? failedPage,
    bool clearFailedPage = false,
    bool? isLoading,
    bool? isLoadingMore,
    AppFailure? failure,
    bool clearFailure = false,
  }) => ConversationState(
    userId: userId,
    conversations: conversations ?? this.conversations,
    page: page ?? this.page,
    totalPages: totalPages ?? this.totalPages,
    failedPage: clearFailedPage ? null : failedPage ?? this.failedPage,
    isLoading: isLoading ?? this.isLoading,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    failure: clearFailure ? null : failure ?? this.failure,
  );
}

class ConversationController extends Notifier<ConversationState> {
  late ConversationRepository _repository;

  @override
  ConversationState build() {
    final session = ref.watch(sessionControllerProvider);
    _repository = ref.watch(conversationRepositoryProvider);
    return ConversationState(userId: session.user?.id);
  }

  Future<void> loadInitial() async {
    state = state.copyWith(isLoading: true, clearFailure: true);
    try {
      final response = await _repository.list(page: 0);
      state = _stateFromResponse(response, replace: true);
    } on Object catch (error) {
      state = state.copyWith(
        isLoading: false,
        failure: FailureMapper.from(error),
        failedPage: 0,
      );
    }
  }

  Future<void> refresh() => loadInitial();

  Future<void> retry() async {
    final failedPage = state.failedPage;
    if (failedPage != null && failedPage > state.page) {
      await loadNext();
      return;
    }
    await loadInitial();
  }

  Future<void> loadNext() async {
    if (!state.hasMore || state.isLoadingMore || state.isLoading) return;
    state = state.copyWith(isLoadingMore: true, clearFailure: true);
    try {
      final response = await _repository.list(page: state.page + 1);
      state = _stateFromResponse(response, replace: false);
    } on Object catch (error) {
      state = state.copyWith(
        isLoadingMore: false,
        failure: FailureMapper.from(error),
        failedPage: state.page + 1,
      );
    }
  }

  Future<void> rename(String id, String title) async {
    final updated = await _repository.rename(id, title.trim());
    applyUpdated(updated);
  }

  /// Replaces a matching conversation in the loaded list without re-fetching.
  void applyUpdated(Conversation updated) {
    state = state.copyWith(
      conversations: [
        for (final item in state.conversations)
          if (item.id == updated.id) updated else item,
      ],
      clearFailure: true,
    );
  }

  Future<void> delete(String id) async {
    await _repository.delete(id);
    state = state.copyWith(
      conversations: state.conversations
          .where((item) => item.id != id)
          .toList(),
      clearFailure: true,
    );
  }

  Future<String> summarize(String id) async {
    final result = await _repository.summarize(id);
    state = state.copyWith(
      conversations: [
        for (final item in state.conversations)
          if (item.id == id) result else item,
      ],
      clearFailure: true,
    );
    return result.summary ?? '';
  }

  ConversationState _stateFromResponse(
    PageResponse<Conversation> response, {
    required bool replace,
  }) {
    final conversations = replace
        ? response.content
        : [
            ...state.conversations,
            for (final item in response.content)
              if (!state.conversations.any(
                (existing) => existing.id == item.id,
              ))
                item,
          ];
    return ConversationState(
      userId: state.userId,
      conversations: conversations,
      page: response.page,
      totalPages: response.totalPages,
      failedPage: null,
    );
  }
}
