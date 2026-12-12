import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/network/failures.dart';
import '../../../core/widgets/app_empty_view.dart';
import '../../../core/widgets/app_error_view.dart';
import '../../auth/presentation/auth_screen_helpers.dart';
import '../domain/conversation.dart';
import 'conversation_controller.dart';
import 'rename_conversation_dialog.dart';

class ConversationHistoryScreen extends ConsumerStatefulWidget {
  const ConversationHistoryScreen({super.key});

  @override
  ConsumerState<ConversationHistoryScreen> createState() =>
      _ConversationHistoryScreenState();
}

class _ConversationHistoryScreenState
    extends ConsumerState<ConversationHistoryScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(conversationControllerProvider.notifier).loadInitial();
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients &&
        _scrollController.position.extentAfter < 240) {
      ref.read(conversationControllerProvider.notifier).loadNext();
    }
  }

  Future<void> _rename(Conversation conversation) async {
    final title = await showRenameConversationDialog(
      context,
      initialTitle: conversation.title,
    );
    if (title == null || !mounted) return;
    try {
      await ref
          .read(conversationControllerProvider.notifier)
          .rename(conversation.id, title);
    } on Object catch (error) {
      _showFailure(error, onRetry: () => _rename(conversation));
    }
  }

  Future<void> _delete(Conversation conversation) async {
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.conversationsDelete),
        content: Text(strings.conversationsDeleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.conversationsDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await ref
          .read(conversationControllerProvider.notifier)
          .delete(conversation.id);
    } on Object catch (error) {
      _showFailure(error, onRetry: () => _delete(conversation));
    }
  }

  Future<void> _summarize(Conversation conversation) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final summary = await ref
          .read(conversationControllerProvider.notifier)
          .summarize(conversation.id);
      if (!mounted) return;
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (context) => SafeArea(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    strings.conversationsSummary,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  SelectableText(
                    summary.isEmpty
                        ? strings.conversationsSummaryEmpty
                        : summary,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } on Object catch (error) {
      _showFailure(error, onRetry: () => _summarize(conversation));
    }
  }

  void _showFailure(Object error, {required VoidCallback onRetry}) {
    if (!mounted) return;
    final strings = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(localizedFailure(strings, FailureMapper.from(error))),
        action: SnackBarAction(label: strings.retry, onPressed: onRetry),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final state = ref.watch(conversationControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(strings.conversationsTitle),
        actions: [
          IconButton(
            tooltip: strings.profileTitle,
            onPressed: () => context.push('/profile'),
            icon: const Icon(Icons.person_outline),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: state.isLoading && state.conversations.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : state.failure != null && state.conversations.isEmpty
          ? AppErrorView(
              message: localizedFailure(strings, state.failure!),
              retryLabel: strings.conversationsRetry,
              onRetry: () =>
                  ref.read(conversationControllerProvider.notifier).retry(),
            )
          : RefreshIndicator(
              onRefresh: () =>
                  ref.read(conversationControllerProvider.notifier).refresh(),
              child: ListView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount:
                    (state.conversations.isEmpty ? 1 : 0) +
                    state.conversations.length +
                    (state.isLoadingMore ? 1 : 0) +
                    (state.failure != null ? 1 : 0),
                itemBuilder: (context, index) {
                  if (state.failure != null &&
                      index == state.conversations.length) {
                    return ListTile(
                      title: Semantics(
                        liveRegion: true,
                        child: Text(localizedFailure(strings, state.failure!)),
                      ),
                      trailing: TextButton(
                        onPressed: () => ref
                            .read(conversationControllerProvider.notifier)
                            .retry(),
                        child: Text(strings.retry),
                      ),
                    );
                  }
                  if (state.isLoadingMore &&
                      index == state.conversations.length) {
                    return const Padding(
                      padding: EdgeInsetsDirectional.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  if (state.conversations.isEmpty) {
                    return SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.6,
                      child: AppEmptyView(
                        message: strings.conversationsEmpty,
                        icon: Icons.forum_outlined,
                      ),
                    );
                  }
                  final conversation = state.conversations[index];
                  return _ConversationTile(
                    conversation: conversation,
                    strings: strings,
                    onOpen: () => context.push(
                      '/chat/${Uri.encodeComponent(conversation.id)}',
                    ),
                    onRename: () => _rename(conversation),
                    onDelete: () => _delete(conversation),
                    onSummarize: () => _summarize(conversation),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/chat'),
        icon: const Icon(Icons.add),
        label: Text(strings.conversationsNew),
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({
    required this.conversation,
    required this.strings,
    required this.onOpen,
    required this.onRename,
    required this.onDelete,
    required this.onSummarize,
  });

  final Conversation conversation;
  final AppLocalizations strings;
  final VoidCallback onOpen;
  final VoidCallback onRename;
  final VoidCallback onDelete;
  final VoidCallback onSummarize;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minTileHeight: 56,
      title: Text(
        conversation.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        MaterialLocalizations.of(context)
            .formatMediumDate(conversation.updatedAt.toLocal()),
      ),
      onTap: onOpen,
      trailing: PopupMenuButton<String>(
        tooltip: strings.moreOptions,
        onSelected: (action) {
          if (action == 'rename') onRename();
          if (action == 'delete') onDelete();
          if (action == 'summarize') onSummarize();
        },
        itemBuilder: (context) => [
          PopupMenuItem(
            value: 'rename',
            child: Text(strings.conversationsRename),
          ),
          PopupMenuItem(
            value: 'delete',
            child: Text(strings.conversationsDelete),
          ),
          PopupMenuItem(
            value: 'summarize',
            child: Text(strings.conversationsSummarize),
          ),
        ],
      ),
    );
  }
}
