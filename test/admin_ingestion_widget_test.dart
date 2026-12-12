import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/core/network/page_response.dart';
import 'package:mo_tourism_chatbot/features/admin/data/admin_remote_data_source.dart';
import 'package:mo_tourism_chatbot/features/admin/data/admin_repository.dart';
import 'package:mo_tourism_chatbot/features/admin/domain/admin_models.dart';
import 'package:mo_tourism_chatbot/features/admin/presentation/admin_ingestion_screen.dart';
import 'package:mo_tourism_chatbot/features/admin/presentation/ingestion_controller.dart';

import 'admin_test_support.dart';

class _IngestionRemote extends AdminRemoteDataSource {
  _IngestionRemote() : super(Dio());

  int pollCount = 0;

  @override
  Future<PageResponse<IngestionJob>> ingestionJobs({
    required int page,
    int size = 20,
  }) async => PageResponse(
    content: const [],
    page: page,
    size: size,
    totalElements: 0,
    totalPages: 0,
    first: true,
    last: true,
  );

  @override
  Future<IngestionJob> uploadIngestion(
    String path, {
    required String fileName,
    required ProgressCallback onSendProgress,
  }) async {
    onSendProgress(1, 1);
    return _job('PENDING');
  }

  @override
  Future<IngestionJob> ingestionJob(String id) async {
    pollCount++;
    return _job(pollCount == 1 ? 'PROCESSING' : 'COMPLETED');
  }
}

IngestionJob _job(String status) => IngestionJob(
  id: 'job-id',
  fileName: 'tourism.jsonl',
  status: status,
  totalDocuments: 2,
  processedDocuments: status == 'COMPLETED' ? 2 : 1,
  failedDocuments: 0,
  startedAt: DateTime.utc(2024),
  completedAt: status == 'COMPLETED' ? DateTime.utc(2024, 1, 2) : null,
  errorDetails: const [],
);

void main() {
  testWidgets('ingestion polls every interval until the job is complete', (
    tester,
  ) async {
    final remote = _IngestionRemote();
    await tester.pumpWidget(
      adminTestApp(
        repository: AdminRepository(remote),
        home: const AdminIngestionScreen(),
      ),
    );
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(AdminIngestionScreen));
    final container = ProviderScope.containerOf(context, listen: false);
    await container
        .read(ingestionControllerProvider.notifier)
        .uploadFile('fake-path', 'tourism.jsonl');
    await tester.pump();

    expect(find.textContaining('Pending'), findsWidgets);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    expect(remote.pollCount, 1);
    expect(find.textContaining('Processing'), findsWidgets);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    expect(remote.pollCount, 2);
    expect(find.textContaining('Completed'), findsWidgets);
    expect(container.read(ingestionControllerProvider).isPolling, isFalse);
  });
}
