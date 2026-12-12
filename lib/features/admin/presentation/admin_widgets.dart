import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/network/failures.dart';
import '../../../core/widgets/app_empty_view.dart';
import '../../../core/widgets/app_error_view.dart';
import '../../auth/presentation/auth_screen_helpers.dart';
import '../domain/admin_models.dart';

class AdminMetricCard extends StatelessWidget {
  const AdminMetricCard({
    required this.label,
    required this.value,
    required this.icon,
    super.key,
  });

  final String label;
  final int value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: colors.primary),
            const SizedBox(height: 8),
            Text(
              value.toString(),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(label),
          ],
        ),
      ),
    );
  }
}

class AdminPageFooter extends StatelessWidget {
  const AdminPageFooter({
    required this.page,
    required this.totalPages,
    required this.onPrevious,
    required this.onNext,
    super.key,
  });

  final int page;
  final int totalPages;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final pageCount = totalPages < 1 ? 1 : totalPages;
    return Padding(
      padding: const EdgeInsetsDirectional.all(12),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 8,
        children: [
          OutlinedButton(
            onPressed: page > 0 ? onPrevious : null,
            child: Text(strings.adminPrevious),
          ),
          Text(strings.adminPage((page + 1).toString(), pageCount.toString())),
          OutlinedButton(
            onPressed: page + 1 < totalPages ? onNext : null,
            child: Text(strings.adminNext),
          ),
        ],
      ),
    );
  }
}

class AdminBarChart extends StatelessWidget {
  const AdminBarChart({required this.title, required this.points, super.key});

  final String title;
  final List<AdminDailyCount> points;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final maxCount = points.fold<int>(
      0,
      (highest, point) => point.count > highest ? point.count : highest,
    );
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            if (points.isEmpty)
              AppEmptyView(message: strings.adminNoMessages)
            else
              for (final point in points)
                Semantics(
                  label: '${point.date}: ${point.count}',
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(bottom: 8),
                    child: Row(
                      children: [
                        SizedBox(width: 92, child: Text(point.date)),
                        Expanded(
                          child: LinearProgressIndicator(
                            minHeight: 10,
                            value: maxCount == 0 ? 0 : point.count / maxCount,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(point.count.toString()),
                      ],
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

Widget adminLoadError(
  BuildContext context,
  Object error,
  VoidCallback onRetry,
) {
  final strings = AppLocalizations.of(context)!;
  return AppErrorView(
    message: localizedFailure(strings, FailureMapper.from(error)),
    retryLabel: strings.retry,
    onRetry: onRetry,
  );
}

Widget adminEmpty(String message, {IconData icon = Icons.inbox_outlined}) =>
    AppEmptyView(message: message, icon: icon);

String adminStatusLabel(AppLocalizations strings, String status) =>
    switch (status) {
      'PENDING' => strings.adminStatusPending,
      'PROCESSING' => strings.adminStatusProcessing,
      'COMPLETED' => strings.adminStatusCompleted,
      'FAILED' => strings.adminStatusFailed,
      _ => status,
    };

String adminOperationLabel(AppLocalizations strings, String operation) =>
    switch (operation) {
      'EMBEDDING' => strings.adminEmbeddingOperation,
      'GENERATION' => strings.adminGenerationOperation,
      'SUMMARIZATION' => strings.adminSummarizationOperation,
      _ => operation,
    };
