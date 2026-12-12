import '../../../core/network/page_response.dart';

int _integer(Object? value) => (value as num).toInt();
double _decimal(Object? value) => (value as num).toDouble();
DateTime _date(Object? value) => DateTime.parse(value as String);

Map<String, dynamic> _object(Object? value) {
  if (value is Map<String, dynamic>) return value;
  throw const FormatException('Expected a JSON object.');
}

List<T> _objects<T>(Object? value, T Function(Map<String, dynamic>) fromJson) {
  if (value is! List) throw const FormatException('Expected a JSON array.');
  return value.map((item) => fromJson(_object(item))).toList(growable: false);
}

class AdminDailyCount {
  const AdminDailyCount({required this.date, required this.count});

  final String date;
  final int count;

  factory AdminDailyCount.fromJson(Map<String, dynamic> json) =>
      AdminDailyCount(
        date: json['date'] as String,
        count: _integer(json['count']),
      );
}

class AdminNameCount {
  const AdminNameCount({required this.name, required this.count});

  final String name;
  final int count;

  factory AdminNameCount.fromJson(Map<String, dynamic> json) => AdminNameCount(
    name: json['name'] as String,
    count: _integer(json['count']),
  );
}

class AdminDashboard {
  const AdminDashboard({
    required this.totalUsers,
    required this.activeUsers,
    required this.totalConversations,
    required this.totalMessages,
    required this.indexedDocuments,
    required this.indexedChunks,
    required this.ingestionJobsByStatus,
    required this.messagesPerDay,
  });

  final int totalUsers;
  final int activeUsers;
  final int totalConversations;
  final int totalMessages;
  final int indexedDocuments;
  final int indexedChunks;
  final Map<String, int> ingestionJobsByStatus;
  final List<AdminDailyCount> messagesPerDay;

  factory AdminDashboard.fromJson(Map<String, dynamic> json) => AdminDashboard(
    totalUsers: _integer(json['totalUsers']),
    activeUsers: _integer(json['activeUsers']),
    totalConversations: _integer(json['totalConversations']),
    totalMessages: _integer(json['totalMessages']),
    indexedDocuments: _integer(json['indexedDocuments']),
    indexedChunks: _integer(json['indexedChunks']),
    ingestionJobsByStatus: _object(json['ingestionJobsByStatus'])
        .map((key, value) => MapEntry(key, _integer(value))),
    messagesPerDay: _objects(json['messagesPerDay'], AdminDailyCount.fromJson),
  );
}

class AdminUser {
  const AdminUser({
    required this.id,
    required this.username,
    required this.email,
    required this.enabled,
    required this.roles,
    required this.createdAt,
    required this.lastLoginAt,
    required this.conversationCount,
    required this.messageCount,
  });

  final String id;
  final String username;
  final String email;
  final bool enabled;
  final List<String> roles;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final int conversationCount;
  final int messageCount;

  factory AdminUser.fromJson(Map<String, dynamic> json) => AdminUser(
    id: json['id'] as String,
    username: json['username'] as String,
    email: json['email'] as String,
    enabled: json['enabled'] as bool,
    roles: List<String>.from(json['roles'] as List),
    createdAt: _date(json['createdAt']),
    lastLoginAt: json['lastLoginAt'] == null
        ? null
        : _date(json['lastLoginAt']),
    conversationCount: _integer(json['conversationCount']),
    messageCount: _integer(json['messageCount']),
  );
}

class AdminConversation {
  const AdminConversation({
    required this.id,
    required this.title,
    required this.userId,
    required this.username,
    required this.email,
    required this.createdAt,
    required this.updatedAt,
    required this.messageCount,
  });

  final String id;
  final String title;
  final String userId;
  final String username;
  final String email;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int messageCount;

  factory AdminConversation.fromJson(Map<String, dynamic> json) =>
      AdminConversation(
        id: json['id'] as String,
        title: json['title'] as String,
        userId: json['userId'] as String,
        username: json['username'] as String,
        email: json['email'] as String,
        createdAt: _date(json['createdAt']),
        updatedAt: _date(json['updatedAt']),
        messageCount: _integer(json['messageCount']),
      );
}

class AdminFeedback {
  const AdminFeedback({
    required this.id,
    required this.messageId,
    required this.userId,
    required this.username,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  final String id;
  final String messageId;
  final String userId;
  final String username;
  final String rating;
  final String? comment;
  final DateTime createdAt;

  factory AdminFeedback.fromJson(Map<String, dynamic> json) => AdminFeedback(
    id: json['id'] as String,
    messageId: json['messageId'] as String,
    userId: json['userId'] as String,
    username: json['username'] as String,
    rating: json['rating'] as String,
    comment: json['comment'] as String?,
    createdAt: _date(json['createdAt']),
  );
}

class AdminDocument {
  const AdminDocument({
    required this.id,
    required this.title,
    required this.destination,
    required this.language,
    required this.category,
    required this.sourceUrl,
    required this.documentType,
    required this.chunkCount,
  });

  final String id;
  final String title;
  final String? destination;
  final String? language;
  final String? category;
  final String? sourceUrl;
  final String? documentType;
  final int chunkCount;

  factory AdminDocument.fromJson(Map<String, dynamic> json) => AdminDocument(
    id: json['id'] as String,
    title: json['title'] as String,
    destination: json['destination'] as String?,
    language: json['language'] as String?,
    category: json['category'] as String?,
    sourceUrl: json['sourceUrl'] as String?,
    documentType: json['documentType'] as String?,
    chunkCount: _integer(json['chunkCount']),
  );
}

class IngestionJob {
  const IngestionJob({
    required this.id,
    required this.fileName,
    required this.status,
    required this.totalDocuments,
    required this.processedDocuments,
    required this.failedDocuments,
    required this.startedAt,
    required this.completedAt,
    required this.errorDetails,
  });

  final String id;
  final String fileName;
  final String status;
  final int totalDocuments;
  final int processedDocuments;
  final int failedDocuments;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final List<String> errorDetails;

  bool get isTerminal => status == 'COMPLETED' || status == 'FAILED';

  factory IngestionJob.fromJson(Map<String, dynamic> json) => IngestionJob(
    id: json['id'] as String,
    fileName: json['fileName'] as String,
    status: json['status'] as String,
    totalDocuments: _integer(json['totalDocuments']),
    processedDocuments: _integer(json['processedDocuments']),
    failedDocuments: _integer(json['failedDocuments']),
    startedAt: json['startedAt'] == null ? null : _date(json['startedAt']),
    completedAt: json['completedAt'] == null
        ? null
        : _date(json['completedAt']),
    errorDetails: List<String>.from(json['errorDetails'] as List? ?? const []),
  );
}

class AdminAiUsage {
  const AdminAiUsage({
    required this.operation,
    required this.model,
    required this.requests,
    required this.reportedRequests,
    required this.inputTokens,
    required this.outputTokens,
    required this.totalTokens,
  });

  final String operation;
  final String model;
  final int requests;
  final int reportedRequests;
  final int inputTokens;
  final int outputTokens;
  final int totalTokens;

  factory AdminAiUsage.fromJson(Map<String, dynamic> json) => AdminAiUsage(
    operation: json['operation'] as String,
    model: json['model'] as String,
    requests: _integer(json['requests']),
    reportedRequests: _integer(json['reportedRequests']),
    inputTokens: _integer(json['inputTokens']),
    outputTokens: _integer(json['outputTokens']),
    totalTokens: _integer(json['totalTokens']),
  );
}

class AdminAnalytics {
  const AdminAnalytics({
    required this.conversationsPerDay,
    required this.messagesPerDay,
    required this.popularDestinations,
    required this.frequentQuestions,
    required this.languagesUsed,
    required this.aiUsage,
    required this.averageResponseLatencyMillis,
    required this.failedRetrievals,
    required this.failedGenerations,
    required this.positiveFeedback,
    required this.negativeFeedback,
  });

  final List<AdminDailyCount> conversationsPerDay;
  final List<AdminDailyCount> messagesPerDay;
  final List<AdminNameCount> popularDestinations;
  final List<AdminNameCount> frequentQuestions;
  final List<AdminNameCount> languagesUsed;
  final List<AdminAiUsage> aiUsage;
  final double averageResponseLatencyMillis;
  final int failedRetrievals;
  final int failedGenerations;
  final int positiveFeedback;
  final int negativeFeedback;

  factory AdminAnalytics.fromJson(Map<String, dynamic> json) => AdminAnalytics(
    conversationsPerDay: _objects(
      json['conversationsPerDay'],
      AdminDailyCount.fromJson,
    ),
    messagesPerDay: _objects(json['messagesPerDay'], AdminDailyCount.fromJson),
    popularDestinations: _objects(
      json['popularDestinations'],
      AdminNameCount.fromJson,
    ),
    frequentQuestions: _objects(
      json['frequentQuestions'],
      AdminNameCount.fromJson,
    ),
    languagesUsed: _objects(json['languagesUsed'], AdminNameCount.fromJson),
    aiUsage: _objects(json['aiUsage'], AdminAiUsage.fromJson),
    averageResponseLatencyMillis: _decimal(
      json['averageResponseLatencyMillis'],
    ),
    failedRetrievals: _integer(json['failedRetrievals']),
    failedGenerations: _integer(json['failedGenerations']),
    positiveFeedback: _integer(json['positiveFeedback']),
    negativeFeedback: _integer(json['negativeFeedback']),
  );
}

class AdminSettings {
  const AdminSettings({
    required this.generationModel,
    required this.embeddingModel,
    required this.embeddingDimensions,
    required this.retrievalTopK,
    required this.chunkTargetTokens,
    required this.chunkMaximumTokens,
    required this.chunkOverlapTokens,
    required this.similarityThreshold,
  });

  final String generationModel;
  final String embeddingModel;
  final int embeddingDimensions;
  final int retrievalTopK;
  final int chunkTargetTokens;
  final int chunkMaximumTokens;
  final int chunkOverlapTokens;
  final double similarityThreshold;

  factory AdminSettings.fromJson(Map<String, dynamic> json) => AdminSettings(
    generationModel: json['generationModel'] as String,
    embeddingModel: json['embeddingModel'] as String,
    embeddingDimensions: _integer(json['embeddingDimensions']),
    retrievalTopK: _integer(json['retrievalTopK']),
    chunkTargetTokens: _integer(json['chunkTargetTokens']),
    chunkMaximumTokens: _integer(json['chunkMaximumTokens']),
    chunkOverlapTokens: _integer(json['chunkOverlapTokens']),
    similarityThreshold: _decimal(json['similarityThreshold']),
  );
}

PageResponse<T> parseAdminPage<T>(
  Map<String, dynamic> json,
  T Function(Map<String, dynamic>) fromJson,
) => PageResponse.fromJson(json, fromJson);
