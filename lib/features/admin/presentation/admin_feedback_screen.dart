import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/network/page_response.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';
import 'admin_scaffold.dart';
import 'admin_widgets.dart';

class AdminFeedbackScreen extends ConsumerStatefulWidget {
  const AdminFeedbackScreen({super.key});

  @override
  ConsumerState<AdminFeedbackScreen> createState() =>
      _AdminFeedbackScreenState();
}

class _AdminFeedbackScreenState extends ConsumerState<AdminFeedbackScreen> {
  int _page = 0;
  late Future<PageResponse<AdminFeedback>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<PageResponse<AdminFeedback>> _load({int page = 0}) {
    _page = page;
    return ref.read(adminRepositoryProvider).feedback(page: page);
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
      title: strings.adminFeedback,
      selectedRoute: '/admin/feedback',
      body: FutureBuilder<PageResponse<AdminFeedback>>(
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
                    ? adminEmpty(
                        strings.adminNoFeedback,
                        icon: Icons.rate_review_outlined,
                      )
                    : ListView.builder(
                        itemCount: response.content.length,
                        itemBuilder: (context, index) {
                          final item = response.content[index];
                          final positive = item.rating == 'POSITIVE';
                          return Card(
                            margin: const EdgeInsetsDirectional.fromSTEB(
                              12,
                              4,
                              12,
                              8,
                            ),
                            child: ListTile(
                              leading: Icon(
                                positive
                                    ? Icons.thumb_up_outlined
                                    : Icons.thumb_down_outlined,
                                color: positive
                                    ? Theme.of(context).colorScheme.primary
                                    : Theme.of(context).colorScheme.error,
                              ),
                              title: Text(item.username),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    positive
                                        ? strings.adminPositive
                                        : strings.adminNegative,
                                  ),
                                  if (item.comment?.isNotEmpty == true)
                                    SelectableText(item.comment!),
                                  SelectableText(
                                    '${strings.adminUserId}: ${item.userId}',
                                  ),
                                ],
                              ),
                              isThreeLine: true,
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
