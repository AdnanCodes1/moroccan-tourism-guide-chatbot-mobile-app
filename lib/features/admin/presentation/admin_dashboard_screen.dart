import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';
import 'admin_scaffold.dart';
import 'admin_widgets.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  late Future<AdminDashboard> _future;

  @override
  void initState() {
    super.initState();
    _future = ref.read(adminRepositoryProvider).dashboard();
  }

  void _reload() {
    setState(() {
      _future = ref.read(adminRepositoryProvider).dashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AdminScaffold(
      title: strings.adminDashboard,
      selectedRoute: '/admin/dashboard',
      body: FutureBuilder<AdminDashboard>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return adminLoadError(context, snapshot.error!, _reload);
          }
          final dashboard = snapshot.data!;
          return LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final columns = width > 900
                  ? 3
                  : width > 560
                  ? 2
                  : 1;
              final cardWidth = (width - (columns - 1) * 12 - 32) / columns;
              return SingleChildScrollView(
                padding: const EdgeInsetsDirectional.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _metric(
                          cardWidth,
                          strings.adminTotalUsers,
                          dashboard.totalUsers,
                          Icons.people_outline,
                        ),
                        _metric(
                          cardWidth,
                          strings.adminActiveUsers,
                          dashboard.activeUsers,
                          Icons.verified_user_outlined,
                        ),
                        _metric(
                          cardWidth,
                          strings.adminTotalConversations,
                          dashboard.totalConversations,
                          Icons.forum_outlined,
                        ),
                        _metric(
                          cardWidth,
                          strings.adminTotalMessages,
                          dashboard.totalMessages,
                          Icons.chat_bubble_outline,
                        ),
                        _metric(
                          cardWidth,
                          strings.adminIndexedDocuments,
                          dashboard.indexedDocuments,
                          Icons.description_outlined,
                        ),
                        _metric(
                          cardWidth,
                          strings.adminIndexedChunks,
                          dashboard.indexedChunks,
                          Icons.segment_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    AdminBarChart(
                      title: strings.adminMessagesPerDay,
                      points: dashboard.messagesPerDay,
                    ),
                    Card(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              strings.adminJobsByStatus,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            for (final entry
                                in dashboard.ingestionJobsByStatus.entries)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  adminStatusLabel(strings, entry.key),
                                ),
                                trailing: Text(entry.value.toString()),
                                minTileHeight: 48,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _metric(double width, String label, int value, IconData icon) =>
      SizedBox(
        width: width,
        height: 128,
        child: AdminMetricCard(label: label, value: value, icon: icon),
      );
}
