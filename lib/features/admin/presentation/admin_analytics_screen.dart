import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';
import 'admin_scaffold.dart';
import 'admin_widgets.dart';

class AdminAnalyticsScreen extends ConsumerStatefulWidget {
  const AdminAnalyticsScreen({super.key});

  @override
  ConsumerState<AdminAnalyticsScreen> createState() =>
      _AdminAnalyticsScreenState();
}

class _AdminAnalyticsScreenState extends ConsumerState<AdminAnalyticsScreen> {
  late Future<AdminAnalytics> _future;

  @override
  void initState() {
    super.initState();
    _future = ref.read(adminRepositoryProvider).analytics();
  }

  void _reload() {
    setState(() {
      _future = ref.read(adminRepositoryProvider).analytics();
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AdminScaffold(
      title: strings.adminAnalytics,
      selectedRoute: '/admin/analytics',
      body: FutureBuilder<AdminAnalytics>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return adminLoadError(context, snapshot.error!, _reload);
          }
          final data = snapshot.data!;
          final feedbackTotal = data.positiveFeedback + data.negativeFeedback;
          final feedbackRatio = feedbackTotal == 0
              ? '—'
              : '${(data.positiveFeedback * 100 / feedbackTotal).toStringAsFixed(1)}%';
          return ListView(
            padding: const EdgeInsetsDirectional.all(16),
            children: [
              AdminBarChart(
                title: strings.adminConversationsPerDay,
                points: data.conversationsPerDay,
              ),
              AdminBarChart(
                title: strings.adminMessagesPerDay,
                points: data.messagesPerDay,
              ),
              _CountSection(
                title: strings.adminPopularDestinations,
                values: data.popularDestinations,
              ),
              _CountSection(
                title: strings.adminFrequentQuestions,
                values: data.frequentQuestions,
              ),
              _CountSection(
                title: strings.adminLanguagesUsed,
                values: data.languagesUsed,
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        strings.adminAiUsage,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: [
                            DataColumn(label: Text(strings.adminOperation)),
                            DataColumn(label: Text(strings.adminModel)),
                            DataColumn(label: Text(strings.adminRequests)),
                            DataColumn(
                              label: Text(strings.adminReportedRequests),
                            ),
                            DataColumn(label: Text(strings.adminInputTokens)),
                            DataColumn(label: Text(strings.adminOutputTokens)),
                            DataColumn(label: Text(strings.adminTotalTokens)),
                          ],
                          rows: [
                            for (final usage in data.aiUsage)
                              DataRow(
                                cells: [
                                  DataCell(
                                    Text(
                                      adminOperationLabel(
                                        strings,
                                        usage.operation,
                                      ),
                                    ),
                                  ),
                                  DataCell(Text(usage.model)),
                                  DataCell(Text('${usage.requests}')),
                                  DataCell(Text('${usage.reportedRequests}')),
                                  DataCell(Text('${usage.inputTokens}')),
                                  DataCell(Text('${usage.outputTokens}')),
                                  DataCell(Text('${usage.totalTokens}')),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _Metric(
                    label: strings.adminAverageLatency,
                    value:
                        '${data.averageResponseLatencyMillis.toStringAsFixed(0)} ms',
                  ),
                  _Metric(
                    label: strings.adminFailedRetrievals,
                    value: data.failedRetrievals.toString(),
                  ),
                  _Metric(
                    label: strings.adminFailedGenerations,
                    value: data.failedGenerations.toString(),
                  ),
                  _Metric(
                    label: strings.adminPositiveFeedback,
                    value: data.positiveFeedback.toString(),
                  ),
                  _Metric(
                    label: strings.adminNegativeFeedback,
                    value: data.negativeFeedback.toString(),
                  ),
                  _Metric(
                    label: strings.adminPositiveFeedbackRatio,
                    value: feedbackRatio,
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CountSection extends StatelessWidget {
  const _CountSection({required this.title, required this.values});

  final String title;
  final List<AdminNameCount> values;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsetsDirectional.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          for (final item in values)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(item.name),
              trailing: Text(item.count.toString()),
              minTileHeight: 48,
            ),
        ],
      ),
    ),
  );
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 220,
    child: Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(value), Text(label)],
        ),
      ),
    ),
  );
}
