import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/failures.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';

final ingestionPollIntervalProvider = Provider<Duration>(
  (ref) => const Duration(seconds: 3),
);

final ingestionControllerProvider =
    NotifierProvider.autoDispose<IngestionController, IngestionState>(
      IngestionController.new,
    );

class IngestionState {
  const IngestionState({
    this.jobs = const [],
    this.job,
    this.page = 0,
    this.totalPages = 0,
    this.isLoadingJobs = false,
    this.isUploading = false,
    this.isPolling = false,
    this.uploadProgress = 0,
    this.failure,
  });

  final List<IngestionJob> jobs;
  final IngestionJob? job;
  final int page;
  final int totalPages;
  final bool isLoadingJobs;
  final bool isUploading;
  final bool isPolling;
  final double uploadProgress;
  final AppFailure? failure;
  bool get hasMore => page + 1 < totalPages;

  IngestionState copyWith({
    List<IngestionJob>? jobs,
    IngestionJob? job,
    bool clearJob = false,
    int? page,
    int? totalPages,
    bool? isLoadingJobs,
    bool? isUploading,
    bool? isPolling,
    double? uploadProgress,
    AppFailure? failure,
    bool clearFailure = false,
  }) => IngestionState(
    jobs: jobs ?? this.jobs,
    job: clearJob ? null : job ?? this.job,
    page: page ?? this.page,
    totalPages: totalPages ?? this.totalPages,
    isLoadingJobs: isLoadingJobs ?? this.isLoadingJobs,
    isUploading: isUploading ?? this.isUploading,
    isPolling: isPolling ?? this.isPolling,
    uploadProgress: uploadProgress ?? this.uploadProgress,
    failure: clearFailure ? null : failure ?? this.failure,
  );
}

class IngestionController extends Notifier<IngestionState> {
  late AdminRepository _repository;
  Timer? _pollTimer;
  bool _pollInProgress = false;

  @override
  IngestionState build() {
    _repository = ref.watch(adminRepositoryProvider);
    ref.onDispose(() => _pollTimer?.cancel());
    return const IngestionState();
  }

  Future<void> loadJobs({int page = 0}) async {
    state = state.copyWith(isLoadingJobs: true, clearFailure: true);
    try {
      final response = await _repository.ingestionJobs(page: page);
      state = state.copyWith(
        jobs: page == 0
            ? response.content
            : [...state.jobs, ...response.content],
        page: response.page,
        totalPages: response.totalPages,
        isLoadingJobs: false,
      );
    } on Object catch (error) {
      state = state.copyWith(
        isLoadingJobs: false,
        failure: FailureMapper.from(error),
      );
    }
  }

  Future<void> uploadFile(String path, String fileName) async {
    state = state.copyWith(
      isUploading: true,
      uploadProgress: 0,
      clearFailure: true,
    );
    try {
      final job = await _repository.uploadIngestion(
        path,
        fileName: fileName,
        onSendProgress: (sent, total) {
          if (total > 0) {
            state = state.copyWith(uploadProgress: sent / total);
          }
        },
      );
      state = state.copyWith(job: job, isUploading: false, uploadProgress: 1);
      _upsertJob(job);
      if (!job.isTerminal) startPolling();
    } on Object catch (error) {
      state = state.copyWith(
        isUploading: false,
        failure: FailureMapper.from(error),
      );
    }
  }

  void startPolling() {
    _pollTimer?.cancel();
    state = state.copyWith(isPolling: true, clearFailure: true);
    _pollTimer = Timer.periodic(
      ref.read(ingestionPollIntervalProvider),
      (_) => unawaited(pollOnce()),
    );
  }

  Future<void> pollOnce() async {
    if (!state.isPolling || _pollInProgress || state.job == null) return;
    _pollInProgress = true;
    try {
      final job = await _repository.ingestionJob(state.job!.id);
      state = state.copyWith(
        job: job,
        isPolling: !job.isTerminal,
        clearFailure: true,
      );
      _upsertJob(job);
      if (job.isTerminal) _pollTimer?.cancel();
    } on Object catch (error) {
      _pollTimer?.cancel();
      state = state.copyWith(
        isPolling: false,
        failure: FailureMapper.from(error),
      );
    } finally {
      _pollInProgress = false;
    }
  }

  void retryPolling() {
    final job = state.job;
    if (job != null && !job.isTerminal) startPolling();
  }

  Future<void> retry() async {
    if (state.job != null && !state.job!.isTerminal) {
      retryPolling();
    } else {
      await loadJobs(page: state.page);
    }
  }

  void _upsertJob(IngestionJob job) {
    final jobs = [...state.jobs];
    final index = jobs.indexWhere((item) => item.id == job.id);
    if (index < 0) {
      jobs.insert(0, job);
    } else {
      jobs[index] = job;
    }
    state = state.copyWith(jobs: jobs);
  }
}
