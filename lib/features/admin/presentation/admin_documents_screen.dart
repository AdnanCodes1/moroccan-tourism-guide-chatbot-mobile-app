import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/network/failures.dart';
import '../../../core/network/page_response.dart';
import '../../auth/presentation/auth_screen_helpers.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';
import 'admin_scaffold.dart';
import 'admin_widgets.dart';

class AdminDocumentsScreen extends ConsumerStatefulWidget {
  const AdminDocumentsScreen({super.key});

  @override
  ConsumerState<AdminDocumentsScreen> createState() =>
      _AdminDocumentsScreenState();
}

class _AdminDocumentsScreenState extends ConsumerState<AdminDocumentsScreen> {
  final _query = TextEditingController();
  final _destination = TextEditingController();
  final _language = TextEditingController();
  final _category = TextEditingController();
  int _page = 0;
  late Future<PageResponse<AdminDocument>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<PageResponse<AdminDocument>> _load({int page = 0}) {
    _page = page;
    return ref
        .read(adminRepositoryProvider)
        .documents(
          query: _query.text,
          destination: _destination.text,
          language: _language.text,
          category: _category.text,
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

  @override
  void dispose() {
    _query.dispose();
    _destination.dispose();
    _language.dispose();
    _category.dispose();
    super.dispose();
  }

  Future<void> _reindex(AdminDocument document) async {
    final strings = AppLocalizations.of(context)!;
    try {
      final count = await ref
          .read(adminRepositoryProvider)
          .reindexDocument(document.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(strings.adminReindexComplete(count.toString()))),
      );
      _goToPage(_page);
    } on Object catch (error) {
      _showError(error, () => _reindex(document));
    }
  }

  Future<void> _delete(AdminDocument document) async {
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(strings.adminConfirmDeleteDocument),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.adminDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await ref.read(adminRepositoryProvider).deleteDocument(document.id);
      if (mounted) _goToPage(_page);
    } on Object catch (error) {
      _showError(error, () => _delete(document));
    }
  }

  void _showError(Object error, VoidCallback retry) {
    if (!mounted) return;
    final strings = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(localizedFailure(strings, FailureMapper.from(error))),
        action: SnackBarAction(label: strings.retry, onPressed: retry),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AdminScaffold(
      title: strings.adminDocuments,
      selectedRoute: '/admin/documents',
      body: FutureBuilder<PageResponse<AdminDocument>>(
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
                  children: [
                    _filterField(_query, strings.adminSearch),
                    _filterField(_destination, strings.adminDestination),
                    _filterField(_language, strings.adminLanguage),
                    _filterField(_category, strings.adminCategory),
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
                        strings.adminNoDocuments,
                        icon: Icons.description_outlined,
                      )
                    : ListView.builder(
                        itemCount: response.content.length,
                        itemBuilder: (context, index) {
                          final document = response.content[index];
                          return Card(
                            margin: const EdgeInsetsDirectional.fromSTEB(
                              12,
                              4,
                              12,
                              8,
                            ),
                            child: Padding(
                              padding: const EdgeInsetsDirectional.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  ListTile(
                                    title: Text(document.title),
                                    subtitle: Text(
                                      [
                                            document.destination,
                                            document.language,
                                            document.category,
                                            document.documentType,
                                          ]
                                          .whereType<String>()
                                          .where((value) => value.isNotEmpty)
                                          .join(' · '),
                                    ),
                                    trailing: Text(
                                      '${document.chunkCount} ${strings.adminChunkCount}',
                                    ),
                                    minTileHeight: 64,
                                  ),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 4,
                                    children: [
                                      OutlinedButton.icon(
                                        onPressed: () => _reindex(document),
                                        icon: const Icon(Icons.refresh),
                                        label: Text(strings.adminReindex),
                                      ),
                                      OutlinedButton.icon(
                                        onPressed: () => _delete(document),
                                        icon: const Icon(Icons.delete_outline),
                                        label: Text(strings.adminDelete),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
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

  Widget _filterField(TextEditingController controller, String label) =>
      SizedBox(
        width: 200,
        child: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: label),
          onSubmitted: (_) => _applyFilters(),
        ),
      );
}
