import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/network/page_response.dart';
import '../../chat/domain/message.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';
import 'admin_scaffold.dart';
import 'admin_widgets.dart';

class AdminConversationsScreen extends ConsumerStatefulWidget {
  const AdminConversationsScreen({super.key});

  @override
  ConsumerState<AdminConversationsScreen> createState() =>
      _AdminConversationsScreenState();
}

class _AdminConversationsScreenState
    extends ConsumerState<AdminConversationsScreen> {
  final _queryController = TextEditingController();
  final _userIdController = TextEditingController();
  DateTime? _from;
  DateTime? _to;
  int _page = 0;
  late Future<PageResponse<AdminConversation>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<PageResponse<AdminConversation>> _load({int page = 0}) {
    _page = page;
    return ref
        .read(adminRepositoryProvider)
        .conversations(
          query: _queryController.text,
          userId: _userIdController.text,
          from: _from,
          to: _to,
          page: page,
        );
  }

  void _applyFilters() {
    setState(() {
      _future = _load();
    });
  }

  void _goToPage(int page) {
    setState(() {
      _future = _load(page: page);
    });
  }

  Future<void> _pickDate({required bool isFrom}) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: (isFrom ? _from : _to) ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
      helpText: AppLocalizations.of(context)!.adminPickDate,
    );
    if (selected == null || !mounted) return;
    setState(() {
      if (isFrom) {
        _from = DateTime(selected.year, selected.month, selected.day);
      } else {
        _to = DateTime(
          selected.year,
          selected.month,
          selected.day,
          23,
          59,
          59,
          999,
        );
      }
    });
  }

  String _dateLabel(DateTime? date) => date == null
      ? ''
      : MaterialLocalizations.of(context).formatMediumDate(date);

  @override
  void dispose() {
    _queryController.dispose();
    _userIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AdminScaffold(
      title: strings.adminConversations,
      selectedRoute: '/admin/conversations',
      body: FutureBuilder<PageResponse<AdminConversation>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return adminLoadError(
              context,
              snapshot.error!,
              () => _goToPage(_page),
            );
          }
          final response = snapshot.data!;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: 220,
                      child: TextField(
                        controller: _queryController,
                        decoration: InputDecoration(
                          labelText: strings.adminSearch,
                        ),
                        onSubmitted: (_) => _applyFilters(),
                      ),
                    ),
                    SizedBox(
                      width: 220,
                      child: TextField(
                        controller: _userIdController,
                        decoration: InputDecoration(
                          labelText: strings.adminUserId,
                        ),
                        onSubmitted: (_) => _applyFilters(),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () => _pickDate(isFrom: true),
                      child: Text(
                        '${strings.adminFrom}: ${_dateLabel(_from).isEmpty ? strings.adminPickDate : _dateLabel(_from)}',
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () => _pickDate(isFrom: false),
                      child: Text(
                        '${strings.adminTo}: ${_dateLabel(_to).isEmpty ? strings.adminPickDate : _dateLabel(_to)}',
                      ),
                    ),
                    FilledButton(
                      onPressed: _applyFilters,
                      child: Text(strings.adminApplyFilters),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: response.content.isEmpty
                    ? adminEmpty(
                        strings.adminNoConversations,
                        icon: Icons.forum_outlined,
                      )
                    : ListView.builder(
                        itemCount: response.content.length,
                        itemBuilder: (context, index) {
                          final conversation = response.content[index];
                          return Card(
                            margin: const EdgeInsetsDirectional.fromSTEB(
                              12,
                              4,
                              12,
                              8,
                            ),
                            child: ListTile(
                              title: Text(conversation.title),
                              subtitle: Text(
                                '${conversation.username} · ${conversation.email}\n${conversation.messageCount} ${strings.adminMessageCount}',
                              ),
                              isThreeLine: true,
                              trailing: Icon(
                                Icons.chevron_right,
                                textDirection: Directionality.of(context),
                              ),
                              onTap: () => context.push(
                                '/admin/conversations/${Uri.encodeComponent(conversation.id)}/messages',
                              ),
                              minTileHeight: 72,
                            ),
                          );
                        },
                      ),
              ),
              AdminPageFooter(
                page: response.page,
                totalPages: response.totalPages,
                onPrevious: () => _goToPage(response.page - 1),
                onNext: () => _goToPage(response.page + 1),
              ),
            ],
          );
        },
      ),
    );
  }
}

class AdminConversationMessagesScreen extends ConsumerStatefulWidget {
  const AdminConversationMessagesScreen({
    required this.conversationId,
    super.key,
  });

  final String conversationId;

  @override
  ConsumerState<AdminConversationMessagesScreen> createState() =>
      _AdminConversationMessagesScreenState();
}

class _AdminConversationMessagesScreenState
    extends ConsumerState<AdminConversationMessagesScreen> {
  int _page = 0;
  late Future<PageResponse<Message>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<PageResponse<Message>> _load({int page = 0}) {
    _page = page;
    return ref
        .read(adminRepositoryProvider)
        .conversationMessages(widget.conversationId, page: page);
  }

  void _goToPage(int page) {
    setState(() {
      _future = _load(page: page);
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AdminScaffold(
      title: strings.adminOpenMessages,
      selectedRoute: '/admin/conversations',
      body: FutureBuilder<PageResponse<Message>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return adminLoadError(
              context,
              snapshot.error!,
              () => _goToPage(_page),
            );
          }
          final response = snapshot.data!;
          return Column(
            children: [
              Expanded(
                child: response.content.isEmpty
                    ? adminEmpty(strings.adminNoMessages)
                    : ListView.builder(
                        itemCount: response.content.length,
                        itemBuilder: (context, index) => _AdminMessageCard(
                          message: response.content[index],
                          strings: strings,
                        ),
                      ),
              ),
              AdminPageFooter(
                page: response.page,
                totalPages: response.totalPages,
                onPrevious: () => _goToPage(response.page - 1),
                onNext: () => _goToPage(response.page + 1),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AdminMessageCard extends StatelessWidget {
  const _AdminMessageCard({required this.message, required this.strings});

  final Message message;
  final AppLocalizations strings;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsetsDirectional.fromSTEB(12, 4, 12, 8),
    child: Padding(
      padding: const EdgeInsetsDirectional.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            message.role == 'USER' ? strings.roleUser : strings.chatAssistant,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          SelectableText(message.content),
          for (final source in message.sources)
            ExpansionTile(
              title: Text(source.title),
              subtitle: Text(
                [source.destination, source.category, source.sourceUrl]
                    .whereType<String>()
                    .where((text) => text.isNotEmpty)
                    .join(' · '),
              ),
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.all(12),
                  child: SelectableText(source.content),
                ),
              ],
            ),
          Text(
            MaterialLocalizations.of(context)
                .formatMediumDate(message.createdAt.toLocal()),
            textAlign: TextAlign.end,
          ),
        ],
      ),
    ),
  );
}
