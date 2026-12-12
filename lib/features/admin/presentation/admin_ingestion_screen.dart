import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../auth/presentation/auth_screen_helpers.dart';
import '../domain/admin_models.dart';
import 'admin_scaffold.dart';
import 'admin_widgets.dart';
import 'ingestion_controller.dart';

const _maximumIngestionFileSize = 20 * 1024 * 1024;

class AdminIngestionScreen extends ConsumerStatefulWidget {
  const AdminIngestionScreen({super.key});

  @override
  ConsumerState<AdminIngestionScreen> createState() =>
      _AdminIngestionScreenState();
}

class _AdminIngestionScreenState extends ConsumerState<AdminIngestionScreen> {
  String? _retryPath;
  String? _retryFileName;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(ingestionControllerProvider.notifier).loadJobs();
    });
  }

  Future<void> _pickAndUpload() async {
    final strings = AppLocalizations.of(context)!;
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['jsonl'],
        withData: false,
      );
      if (result == null || !mounted) return;
      final file = result.files.single;
      if (!file.name.toLowerCase().endsWith('.jsonl')) {
        _showMessage(strings.adminFileTypeInvalid, retry: _pickAndUpload);
        return;
      }
      if (file.size > _maximumIngestionFileSize) {
        _showMessage(strings.adminFileTooLarge, retry: _pickAndUpload);
        return;
      }
      final path = file.path;
      if (path == null) {
        _showMessage(strings.failureUnknown, retry: _pickAndUpload);
        return;
      }
      await _upload(path, file.name);
    } on PlatformException {
      if (mounted) _showMessage(strings.failureUnknown, retry: _pickAndUpload);
    }
  }

  Future<void> _upload(String path, String fileName) async {
    _retryPath = path;
    _retryFileName = fileName;
    await ref
        .read(ingestionControllerProvider.notifier)
        .uploadFile(path, fileName);
    if (!mounted) return;
    final state = ref.read(ingestionControllerProvider);
    if (state.failure == null) {
      _retryPath = null;
      _retryFileName = null;
      if (state.job != null) {
        _showMessage(AppLocalizations.of(context)!.adminIngestionQueued);
      }
    }
  }

  void _showMessage(String message, {VoidCallback? retry}) {
    if (!mounted) return;
    final strings = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        action: retry == null
            ? null
            : SnackBarAction(label: strings.retry, onPressed: retry),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final state = ref.watch(ingestionControllerProvider);
    final controller = ref.read(ingestionControllerProvider.notifier);
    final canRetryUpload = state.failure != null && _retryPath != null;
    return AdminScaffold(
      title: strings.adminIngestion,
      selectedRoute: '/admin/ingestion',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FilledButton.icon(
                      onPressed: state.isUploading ? null : _pickAndUpload,
                      icon: const Icon(Icons.upload_file),
                      label: Text(strings.adminPickJsonl),
                    ),
                    if (state.isUploading) Text(strings.adminUploadProgress),
                  ],
                ),
                if (state.isUploading) ...[
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: state.uploadProgress),
                ],
                if (state.failure != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 8),
                    child: MaterialBanner(
                      content: Text(localizedFailure(strings, state.failure!)),
                      actions: [
                        TextButton(
                          onPressed: canRetryUpload
                              ? () => _upload(_retryPath!, _retryFileName!)
                              : controller.retry,
                          child: Text(
                            canRetryUpload
                                ? strings.retry
                                : state.job != null && !state.job!.isTerminal
                                ? strings.adminRetryPolling
                                : strings.retry,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (state.job != null)
                  _JobProgressCard(
                    job: state.job!,
                    isPolling: state.isPolling,
                    strings: strings,
                    onRetry: controller.retryPolling,
                  ),
              ],
            ),
          ),
          Expanded(
            child: state.isLoadingJobs && state.jobs.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : state.jobs.isEmpty
                ? adminEmpty(
                    strings.adminNoJobs,
                    icon: Icons.cloud_upload_outlined,
                  )
                : ListView.builder(
                    itemCount: state.jobs.length,
                    itemBuilder: (context, index) =>
                        _JobListTile(job: state.jobs[index], strings: strings),
                  ),
          ),
          AdminPageFooter(
            page: state.page,
            totalPages: state.totalPages,
            onPrevious: () => controller.loadJobs(page: state.page - 1),
            onNext: () => controller.loadJobs(page: state.page + 1),
          ),
        ],
      ),
    );
  }
}

class _JobProgressCard extends StatelessWidget {
  const _JobProgressCard({
    required this.job,
    required this.isPolling,
    required this.strings,
    required this.onRetry,
  });

  final IngestionJob job;
  final bool isPolling;
  final AppLocalizations strings;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsetsDirectional.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(job.fileName, style: Theme.of(context).textTheme.titleMedium),
          Text(
            '${strings.adminStatus}: ${adminStatusLabel(strings, job.status)}',
          ),
          Text('${strings.adminTotalDocuments}: ${job.totalDocuments}'),
          Text('${strings.adminProcessedDocuments}: ${job.processedDocuments}'),
          Text('${strings.adminFailedDocuments}: ${job.failedDocuments}'),
          if (isPolling) ...[
            const SizedBox(height: 8),
            const LinearProgressIndicator(),
          ],
          if (job.errorDetails.isNotEmpty)
            ExpansionTile(
              title: Text(strings.adminErrorDetails),
              children: [
                for (final detail in job.errorDetails)
                  ListTile(title: SelectableText(detail), minTileHeight: 48),
              ],
            ),
          if (job.status == 'FAILED' && job.errorDetails.isEmpty)
            Text(strings.failureServer),
          if (!job.isTerminal && !isPolling)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton(
                onPressed: onRetry,
                child: Text(strings.adminRetryPolling),
              ),
            ),
        ],
      ),
    ),
  );
}

class _JobListTile extends StatelessWidget {
  const _JobListTile({required this.job, required this.strings});

  final IngestionJob job;
  final AppLocalizations strings;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsetsDirectional.fromSTEB(12, 4, 12, 8),
    child: ExpansionTile(
      title: Text(job.fileName),
      subtitle: Text(
        '${adminStatusLabel(strings, job.status)} · ${job.processedDocuments}/${job.totalDocuments}',
      ),
      childrenPadding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 12),
      children: [
        Text('${strings.adminFailedDocuments}: ${job.failedDocuments}'),
        for (final detail in job.errorDetails)
          ListTile(title: SelectableText(detail), minTileHeight: 48),
      ],
    ),
  );
}
