import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_dependencies.dart';
import '../../../core/network/page_response.dart';
import '../../chat/domain/message.dart';
import '../domain/admin_models.dart';
import 'admin_remote_data_source.dart';

class AdminRepository {
  AdminRepository(this._remote);

  final AdminRemoteDataSource _remote;

  Future<AdminDashboard> dashboard() => _remote.dashboard();

  Future<PageResponse<AdminUser>> users({
    String? query,
    String? role,
    bool? enabled,
    required int page,
  }) => _remote.users(query: query, role: role, enabled: enabled, page: page);

  Future<AdminUser> user(String id) => _remote.user(id);
  Future<AdminUser> setUserEnabled(String id, bool enabled) =>
      _remote.setUserEnabled(id, enabled);
  Future<AdminUser> setUserRoles(String id, List<String> roles) =>
      _remote.setUserRoles(id, roles);

  Future<PageResponse<AdminConversation>> conversations({
    String? query,
    String? userId,
    DateTime? from,
    DateTime? to,
    required int page,
  }) => _remote.conversations(
    query: query,
    userId: userId,
    from: from,
    to: to,
    page: page,
  );

  Future<PageResponse<Message>> conversationMessages(
    String conversationId, {
    required int page,
  }) => _remote.conversationMessages(conversationId, page: page);

  Future<PageResponse<AdminFeedback>> feedback({required int page}) =>
      _remote.feedback(page: page);
  Future<AdminAnalytics> analytics() => _remote.analytics();
  Future<AdminSettings> settings() => _remote.settings();

  Future<PageResponse<AdminDocument>> documents({
    String? query,
    String? destination,
    String? language,
    String? category,
    required int page,
  }) => _remote.documents(
    query: query,
    destination: destination,
    language: language,
    category: category,
    page: page,
  );

  Future<int> reindexDocument(String id) => _remote.reindexDocument(id);
  Future<void> deleteDocument(String id) => _remote.deleteDocument(id);
  Future<PageResponse<IngestionJob>> ingestionJobs({required int page}) =>
      _remote.ingestionJobs(page: page);
  Future<IngestionJob> ingestionJob(String id) => _remote.ingestionJob(id);

  Future<IngestionJob> uploadIngestion(
    String path, {
    required String fileName,
    required ProgressCallback onSendProgress,
  }) => _remote.uploadIngestion(
    path,
    fileName: fileName,
    onSendProgress: onSendProgress,
  );
}

final adminRepositoryProvider = Provider<AdminRepository>(
  (ref) => AdminRepository(
    AdminRemoteDataSource(ref.watch(appDependenciesProvider).dio),
  ),
);
