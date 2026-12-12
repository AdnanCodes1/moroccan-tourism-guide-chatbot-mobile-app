import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/network/failures.dart';
import '../../../core/widgets/app_empty_view.dart';
import '../../../core/widgets/app_error_view.dart';
import '../../../core/widgets/markdown_message_text.dart';
import '../../auth/presentation/auth_screen_helpers.dart';
import '../../auth/presentation/session_controller.dart';
import '../../conversations/presentation/rename_conversation_dialog.dart';
import '../domain/chat_bubble.dart';
import '../domain/source.dart';
import 'chat_controller.dart';

class ChatHomeScreen extends ConsumerStatefulWidget {
  const ChatHomeScreen({super.key, this.conversationId});

  final String? conversationId;

  @override
  ConsumerState<ChatHomeScreen> createState() => _ChatHomeScreenState();
}

class _ChatHomeScreenState extends ConsumerState<ChatHomeScreen> {
  final _questionController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = ref.read(chatControllerProvider.notifier);
      final conversationId = widget.conversationId;
      if (conversationId == null) {
        controller.startNewChat();
      } else {
        controller.openConversation(conversationId);
      }
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _questionController.dispose();
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels <= 80) {
      ref.read(chatControllerProvider.notifier).loadEarlier();
    }
  }

  Future<void> _send() async {
    final question = _questionController.text;
    if (question.trim().isEmpty || question.trim().length > 4000) return;
    _questionController.clear();
    await ref.read(chatControllerProvider.notifier).send(question: question);
    if (_scrollController.hasClients) {
      await _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _retry() async {
    final controller = ref.read(chatControllerProvider.notifier);
    final strings = AppLocalizations.of(context)!;
    if (!ref.read(chatControllerProvider).retryNeedsConfirmation) {
      await controller.retryFailedQuestion();
    }
    if (!mounted || !ref.read(chatControllerProvider).retryNeedsConfirmation) {
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.chatReaskTitle),
        content: Text(strings.chatReaskBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.chatReaskConfirm),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (confirmed == true) {
      await controller.retryFailedQuestion();
    } else {
      controller.cancelRetryConfirmation();
    }
  }

  Future<void> _openSource(Source source) async {
    final url = source.sourceUrl;
    final uri = url == null ? null : Uri.tryParse(url);
    if (uri == null ||
        !const {'http', 'https'}.contains(uri.scheme.toLowerCase()) ||
        uri.host.isEmpty) {
      return;
    }
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) {
      final strings = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(strings.failureOpenSource),
          action: SnackBarAction(
            label: strings.retry,
            onPressed: () => _openSource(source),
          ),
        ),
      );
    }
  }

  Future<void> _showFeedback(ChatBubble bubble, String rating) async {
    final strings = AppLocalizations.of(context)!;
    final commentController = TextEditingController();
    final messageId = bubble.serverId;
    if (messageId == null) return;
    final comment = await showModalBottomSheet<String?>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          20,
          20,
          20,
          MediaQuery.viewInsetsOf(sheetContext).bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              rating == 'POSITIVE'
                  ? strings.feedbackPositive
                  : strings.feedbackNegative,
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: commentController,
              maxLength: 1000,
              maxLines: 4,
              decoration: InputDecoration(labelText: strings.feedbackComment),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () =>
                  Navigator.pop(sheetContext, commentController.text),
              child: Text(strings.feedbackSubmit),
            ),
          ],
        ),
      ),
    );
    commentController.dispose();
    if (comment == null || !mounted) return;
    await _submitFeedback(messageId, rating, comment, strings);
  }

  Future<void> _renameConversation(String currentTitle) async {
    final title = await showRenameConversationDialog(
      context,
      initialTitle: currentTitle,
    );
    if (title == null || !mounted) return;
    try {
      await ref.read(chatControllerProvider.notifier).renameConversation(title);
    } on Object catch (error) {
      if (!mounted) return;
      final strings = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(localizedFailure(strings, FailureMapper.from(error))),
          action: SnackBarAction(
            label: strings.retry,
            onPressed: () => _renameConversation(title),
          ),
        ),
      );
    }
  }

  Future<void> _submitFeedback(
    String messageId,
    String rating,
    String comment,
    AppLocalizations strings,
  ) async {
    try {
      final submitted = await ref
          .read(chatControllerProvider.notifier)
          .submitFeedback(
            messageId: messageId,
            rating: rating,
            comment: comment,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            submitted ? strings.feedbackSent : strings.feedbackAlreadySubmitted,
          ),
        ),
      );
    } on Object catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(localizedFailure(strings, FailureMapper.from(error))),
          action: SnackBarAction(
            label: strings.retry,
            onPressed: () {
              _submitFeedback(messageId, rating, comment, strings);
            },
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final chat = ref.watch(chatControllerProvider);
    final isAdmin = ref.watch(sessionControllerProvider).isAdmin;
    final inlineLoadFailure =
        chat.failure != null &&
        chat.failedQuestion == null &&
        chat.bubbles.isEmpty;
    final displayTitle = (chat.conversationTitle?.trim().isNotEmpty ?? false)
        ? chat.conversationTitle!.trim()
        : strings.chatHomeTitle;
    return Scaffold(
      appBar: AppBar(
        title: chat.conversationId == null
            ? Text(strings.chatHomeTitle)
            : Semantics(
                label: strings.conversationsRename,
                button: true,
                child: Tooltip(
                  message: strings.conversationsRename,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () =>
                        _renameConversation(chat.conversationTitle ?? ''),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 48),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 6,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                displayTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.edit_outlined, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
        actions: [
          PopupMenuButton<String>(
            tooltip: strings.moreOptions,
            onSelected: (action) {
              switch (action) {
                case 'new':
                  ref.read(chatControllerProvider.notifier).startNewChat();
                  context.go('/chat');
                case 'history':
                  context.push('/conversations');
                case 'profile':
                  context.push('/profile');
                case 'admin':
                  context.go('/admin/dashboard');
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'new', child: Text(strings.chatNew)),
              PopupMenuItem(value: 'history', child: Text(strings.chatHistory)),
              PopupMenuItem(
                value: 'profile',
                child: Text(strings.profileTitle),
              ),
              if (isAdmin)
                PopupMenuItem(
                  value: 'admin',
                  child: Text(strings.adminDashboard),
                ),
            ],
            icon: const Icon(Icons.more_vert),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          if (chat.failure != null && !inlineLoadFailure)
            MaterialBanner(
              content: Text(
                chat.failedQuestion != null
                    ? strings.chatRetryNotice
                    : localizedFailure(strings, chat.failure!),
              ),
              actions: [
                if (chat.failedQuestion != null)
                  TextButton(
                    onPressed: chat.isSending ? null : _retry,
                    child: Text(strings.chatRetry),
                  )
                else
                  TextButton(
                    onPressed:
                        chat.failureAction == ChatFailureAction.loadEarlier
                        ? ref.read(chatControllerProvider.notifier).loadEarlier
                        : chat.conversationId == null
                        ? null
                        : () => ref
                              .read(chatControllerProvider.notifier)
                              .openConversation(chat.conversationId!),
                    child: Text(strings.retry),
                  ),
              ],
            ),
          Expanded(
            child: chat.isLoadingMessages && chat.bubbles.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : inlineLoadFailure
                ? AppErrorView(
                    message: localizedFailure(strings, chat.failure!),
                    retryLabel: strings.retry,
                    onRetry: () {
                      final controller = ref.read(
                        chatControllerProvider.notifier,
                      );
                      if (chat.failureAction == ChatFailureAction.loadEarlier) {
                        controller.loadEarlier();
                      } else if (chat.conversationId != null) {
                        controller.openConversation(chat.conversationId!);
                      }
                    },
                  )
                : chat.bubbles.isEmpty
                ? AppEmptyView(
                    message: strings.chatWelcome,
                    icon: Icons.travel_explore_outlined,
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsetsDirectional.all(16),
                    itemCount:
                        chat.bubbles.length +
                        (chat.isLoadingEarlier ? 1 : 0) +
                        (chat.isSending ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (chat.isLoadingEarlier && index == 0) {
                        return const Padding(
                          padding: EdgeInsetsDirectional.all(12),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      final bubbleIndex =
                          index - (chat.isLoadingEarlier ? 1 : 0);
                      if (chat.isSending &&
                          bubbleIndex == chat.bubbles.length) {
                        return Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 12,
                            ),
                            child: Chip(
                              avatar: const SizedBox.square(
                                dimension: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                              label: Text(strings.chatThinking),
                            ),
                          ),
                        );
                      }
                      return _MessageTile(
                        bubble: chat.bubbles[bubbleIndex],
                        strings: strings,
                        isFeedbackSubmitted: chat.submittedFeedback.contains(
                          chat.bubbles[bubbleIndex].serverId,
                        ),
                        onOpenSource: _openSource,
                        onFeedback: (rating) =>
                            _showFeedback(chat.bubbles[bubbleIndex], rating),
                      );
                    },
                  ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _questionController,
                      minLines: 1,
                      maxLines: 5,
                      maxLength: 4000,
                      textInputAction: TextInputAction.newline,
                      decoration: InputDecoration(
                        hintText: strings.chatInputHint,
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Semantics(
                    label: strings.chatSend,
                    button: true,
                    child: IconButton.filled(
                      tooltip: strings.chatSend,
                      onPressed:
                          chat.isSending ||
                              _questionController.text.trim().isEmpty ||
                              _questionController.text.trim().length > 4000
                          ? null
                          : _send,
                      icon: Icon(
                        Icons.send,
                        textDirection: Directionality.of(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageTile extends StatelessWidget {
  const _MessageTile({
    required this.bubble,
    required this.strings,
    required this.isFeedbackSubmitted,
    required this.onOpenSource,
    required this.onFeedback,
  });

  final ChatBubble bubble;
  final AppLocalizations strings;
  final bool isFeedbackSubmitted;
  final ValueChanged<Source> onOpenSource;
  final ValueChanged<String> onFeedback;

  @override
  Widget build(BuildContext context) {
    final isUser = bubble.role == 'USER';
    final colors = Theme.of(context).colorScheme;
    return Align(
      alignment: isUser
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Card(
          color: isUser ? colors.primaryContainer : colors.surfaceContainerHigh,
          margin: const EdgeInsetsDirectional.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (isUser)
                  SelectableText(bubble.content)
                else
                  MarkdownMessageText(bubble.content),
                if (bubble.isFailed) ...[
                  const SizedBox(height: 8),
                  Text(
                    strings.chatRetryNotice,
                    style: TextStyle(color: colors.error),
                  ),
                ],
                if (!isUser && bubble.sources.isNotEmpty)
                  ExpansionTile(
                    tilePadding: EdgeInsets.zero,
                    childrenPadding: EdgeInsets.zero,
                    title: Text(strings.chatSources),
                    children: [
                      for (final source in bubble.sources)
                        _SourceTile(
                          source: source,
                          strings: strings,
                          onOpen: onOpenSource,
                        ),
                    ],
                  ),
                if (!isUser && bubble.serverId != null)
                  Wrap(
                    spacing: 4,
                    children: [
                      Semantics(
                        label: strings.feedbackPositive,
                        button: true,
                        child: IconButton(
                          tooltip: strings.feedbackPositive,
                          onPressed: isFeedbackSubmitted
                              ? null
                              : () => onFeedback('POSITIVE'),
                          icon: const Icon(Icons.thumb_up_outlined),
                        ),
                      ),
                      Semantics(
                        label: strings.feedbackNegative,
                        button: true,
                        child: IconButton(
                          tooltip: strings.feedbackNegative,
                          onPressed: isFeedbackSubmitted
                              ? null
                              : () => onFeedback('NEGATIVE'),
                          icon: const Icon(Icons.thumb_down_outlined),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SourceTile extends StatelessWidget {
  const _SourceTile({
    required this.source,
    required this.strings,
    required this.onOpen,
  });

  final Source source;
  final AppLocalizations strings;
  final ValueChanged<Source> onOpen;

  @override
  Widget build(BuildContext context) {
    final snippet = source.content.length > 240
        ? '${source.content.substring(0, 240)}…'
        : source.content;
    final uri = source.sourceUrl == null
        ? null
        : Uri.tryParse(source.sourceUrl!);
    final hasValidUrl =
        uri != null &&
        const {'http', 'https'}.contains(uri.scheme.toLowerCase()) &&
        uri.host.isNotEmpty;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(source.title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (source.destination?.isNotEmpty == true)
            Text('${strings.sourceDestination}: ${source.destination}'),
          if (source.category?.isNotEmpty == true)
            Text('${strings.sourceCategory}: ${source.category}'),
          Text('${strings.sourceScore}: ${source.score.toStringAsFixed(2)}'),
          const SizedBox(height: 4),
          Text(snippet),
        ],
      ),
      trailing: !hasValidUrl
          ? null
          : Semantics(
              label: strings.openSource,
              button: true,
              child: IconButton(
                tooltip: strings.openSource,
                onPressed: () => onOpen(source),
                icon: const Icon(Icons.open_in_new),
              ),
            ),
    );
  }
}
