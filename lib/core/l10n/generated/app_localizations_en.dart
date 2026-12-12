// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Morocco Travel Assistant';

  @override
  String get language => 'Language';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get usernameOrEmail => 'Username or email';

  @override
  String get username => 'Username';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get login => 'Sign in';

  @override
  String get register => 'Create account';

  @override
  String get noAccount => 'New here? Create an account';

  @override
  String get hasAccount => 'Already have an account? Sign in';

  @override
  String get restoreSession => 'Restoring your session…';

  @override
  String get retry => 'Retry';

  @override
  String get continueToLogin => 'Continue to sign in';

  @override
  String get chatHomeTitle => 'Morocco Travel Assistant';

  @override
  String get chatHomeBody =>
      'Your account is ready. Chat features will be available here.';

  @override
  String get logout => 'Sign out';

  @override
  String get adminTitle => 'Administrator';

  @override
  String get validationUsername =>
      'Username must be 3–50 characters and use only letters, numbers, dots, underscores, or hyphens.';

  @override
  String get validationEmail => 'Enter a valid email address.';

  @override
  String get validationPassword => 'Password must be 8–72 characters.';

  @override
  String get failureValidation =>
      'Check the information you entered and try again.';

  @override
  String get failureUnauthorized =>
      'Your session is invalid. Please sign in again.';

  @override
  String get failureForbidden => 'You do not have permission to do that.';

  @override
  String get failureNotFound => 'The requested resource could not be found.';

  @override
  String get failureConflict => 'This request conflicts with existing data.';

  @override
  String get failureNetwork =>
      'Could not connect. Check your internet connection and try again.';

  @override
  String get failureTimeout => 'The request took too long. Please try again.';

  @override
  String get failureServer =>
      'The service is temporarily unavailable. Please try again.';

  @override
  String get failureUnknown => 'Something went wrong. Please try again.';

  @override
  String get chatNew => 'New chat';

  @override
  String get chatHistory => 'History';

  @override
  String get chatWelcome => 'Ask a question to start exploring Morocco.';

  @override
  String get chatInputHint => 'Ask about travelling in Morocco…';

  @override
  String get chatSend => 'Send message';

  @override
  String get chatFilters => 'Optional filters';

  @override
  String get chatDestination => 'Destination (optional)';

  @override
  String get chatCategory => 'Category (optional)';

  @override
  String get chatLanguage => 'Answer language (optional)';

  @override
  String get chatThinking => 'Thinking…';

  @override
  String get chatSources => 'Sources';

  @override
  String get sourceDestination => 'Destination';

  @override
  String get sourceCategory => 'Category';

  @override
  String get sourceScore => 'Score';

  @override
  String get openSource => 'Open source link';

  @override
  String get chatRetryNotice =>
      'Your message may have been saved on the server even though no answer was generated.';

  @override
  String get chatRetry => 'Retry';

  @override
  String get chatReaskTitle => 'Message may already be saved';

  @override
  String get chatReaskBody =>
      'The server may already have stored this question. Send it again anyway?';

  @override
  String get chatReaskConfirm => 'Send again';

  @override
  String get cancel => 'Cancel';

  @override
  String get feedbackPositive => 'Helpful';

  @override
  String get feedbackNegative => 'Not helpful';

  @override
  String get feedbackComment => 'Comment (optional, up to 1000 characters)';

  @override
  String get feedbackSubmit => 'Submit feedback';

  @override
  String get feedbackSent => 'Feedback submitted.';

  @override
  String get feedbackAlreadySubmitted =>
      'Feedback was already submitted for this answer.';

  @override
  String get conversationsTitle => 'Conversation history';

  @override
  String get conversationsEmpty => 'No conversations yet. Start a new chat.';

  @override
  String get conversationsNew => 'New chat';

  @override
  String get conversationsRename => 'Rename';

  @override
  String get conversationsDelete => 'Delete';

  @override
  String get conversationsDeleteConfirm =>
      'Delete this conversation? This cannot be undone.';

  @override
  String get conversationsSummarize => 'Summarize';

  @override
  String get conversationsSummary => 'Conversation summary';

  @override
  String get conversationsSummaryEmpty => 'No summary is available.';

  @override
  String get conversationsLoadError => 'Could not load conversations.';

  @override
  String get conversationsRetry => 'Retry';

  @override
  String get conversationsRenameTitle => 'Conversation title';

  @override
  String get conversationsRenameInvalid =>
      'Enter a title with 1–200 characters.';

  @override
  String get moreOptions => 'More options';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileRoles => 'Roles';

  @override
  String profileMemberSince(String date) {
    return 'Member since $date';
  }

  @override
  String get profileLogoutConfirmTitle => 'Sign out?';

  @override
  String get profileLogoutConfirmBody =>
      'This will sign you out of this device.';

  @override
  String get profileLogoutServerWarning =>
      'You were signed out on this device, but the server could not confirm sign-out.';

  @override
  String get roleUser => 'User';

  @override
  String get roleAdmin => 'Administrator';

  @override
  String get themeMode => 'Appearance';

  @override
  String get themeSystem => 'Use device setting';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get failureOpenSource =>
      'Could not open this source. Please try again.';

  @override
  String get adminPlaceholder =>
      'Administrator tools are not included in this phase.';

  @override
  String get adminDashboard => 'Dashboard';

  @override
  String get adminUsers => 'Users';

  @override
  String get adminConversations => 'Conversations';

  @override
  String get adminFeedback => 'Feedback';

  @override
  String get adminAnalytics => 'Analytics';

  @override
  String get adminSettings => 'Settings';

  @override
  String get adminDocuments => 'Documents';

  @override
  String get adminIngestion => 'Ingestion';

  @override
  String get adminSearch => 'Search';

  @override
  String get adminRole => 'Role';

  @override
  String get adminEnabledFilter => 'Account status';

  @override
  String get adminAll => 'All';

  @override
  String get adminEnabled => 'Enabled';

  @override
  String get adminDisabled => 'Disabled';

  @override
  String get adminApplyFilters => 'Apply filters';

  @override
  String get adminPrevious => 'Previous';

  @override
  String get adminNext => 'Next';

  @override
  String adminPage(String page, String total) {
    return 'Page $page of $total';
  }

  @override
  String get adminNoUsers => 'No users match these filters.';

  @override
  String get adminNoConversations => 'No conversations match these filters.';

  @override
  String get adminNoFeedback => 'No feedback has been submitted.';

  @override
  String get adminNoDocuments => 'No documents match these filters.';

  @override
  String get adminNoJobs => 'No ingestion jobs yet.';

  @override
  String get adminNoMessages => 'This conversation has no messages.';

  @override
  String get adminUserDetails => 'User details';

  @override
  String get adminUserId => 'User ID';

  @override
  String get adminCreatedAt => 'Created';

  @override
  String get adminLastLogin => 'Last login';

  @override
  String get adminConversationCount => 'Conversations';

  @override
  String get adminMessageCount => 'Messages';

  @override
  String get adminEnable => 'Enable account';

  @override
  String get adminDisable => 'Disable account';

  @override
  String get adminChangeRoles => 'Change roles';

  @override
  String get adminConfirmEnable => 'Enable this user account?';

  @override
  String get adminConfirmDisable => 'Disable this user account?';

  @override
  String get adminConfirmRoles => 'Save the selected roles?';

  @override
  String get adminSelfDisableBlocked => 'You cannot disable your own account.';

  @override
  String get adminSelfRoleBlocked =>
      'You cannot remove your own administrator role.';

  @override
  String get adminAtLeastOneRole => 'Select at least one role.';

  @override
  String get adminUserUpdated => 'User updated.';

  @override
  String get adminFrom => 'From';

  @override
  String get adminTo => 'To';

  @override
  String get adminPickDate => 'Choose date';

  @override
  String get adminOpenMessages => 'View messages';

  @override
  String get adminRating => 'Rating';

  @override
  String get adminComment => 'Comment';

  @override
  String get adminPositive => 'Positive';

  @override
  String get adminNegative => 'Negative';

  @override
  String get adminTotalUsers => 'Total users';

  @override
  String get adminActiveUsers => 'Active users';

  @override
  String get adminTotalConversations => 'Total conversations';

  @override
  String get adminTotalMessages => 'Total messages';

  @override
  String get adminIndexedDocuments => 'Indexed documents';

  @override
  String get adminIndexedChunks => 'Indexed chunks';

  @override
  String get adminMessagesPerDay => 'Messages per day';

  @override
  String get adminConversationsPerDay => 'Conversations per day';

  @override
  String get adminJobsByStatus => 'Ingestion jobs by status';

  @override
  String get adminPopularDestinations => 'Popular destinations';

  @override
  String get adminFrequentQuestions => 'Frequent questions';

  @override
  String get adminLanguagesUsed => 'Languages used';

  @override
  String get adminAiUsage => 'AI usage';

  @override
  String get adminOperation => 'Operation';

  @override
  String get adminModel => 'Model';

  @override
  String get adminRequests => 'Requests';

  @override
  String get adminReportedRequests => 'Reported requests';

  @override
  String get adminInputTokens => 'Input tokens';

  @override
  String get adminOutputTokens => 'Output tokens';

  @override
  String get adminTotalTokens => 'Total tokens';

  @override
  String get adminAverageLatency => 'Average response latency';

  @override
  String get adminFailedRetrievals => 'Failed retrievals';

  @override
  String get adminFailedGenerations => 'Failed generations';

  @override
  String get adminPositiveFeedback => 'Positive feedback';

  @override
  String get adminNegativeFeedback => 'Negative feedback';

  @override
  String get adminGenerationModel => 'Generation model';

  @override
  String get adminEmbeddingModel => 'Embedding model';

  @override
  String get adminEmbeddingDimensions => 'Embedding dimensions';

  @override
  String get adminRetrievalTopK => 'Retrieval top K';

  @override
  String get adminChunkTargetTokens => 'Chunk target tokens';

  @override
  String get adminChunkMaximumTokens => 'Chunk maximum tokens';

  @override
  String get adminChunkOverlapTokens => 'Chunk overlap tokens';

  @override
  String get adminSimilarityThreshold => 'Similarity threshold';

  @override
  String get adminDestination => 'Destination';

  @override
  String get adminLanguage => 'Language';

  @override
  String get adminCategory => 'Category';

  @override
  String get adminDocumentType => 'Document type';

  @override
  String get adminChunkCount => 'Chunks';

  @override
  String get adminReindex => 'Reindex';

  @override
  String get adminDelete => 'Delete';

  @override
  String get adminConfirmDeleteDocument =>
      'Delete this document and its indexed chunks?';

  @override
  String adminReindexComplete(String count) {
    return 'Reindex complete: $count chunks indexed.';
  }

  @override
  String get adminPickJsonl => 'Select a .jsonl file';

  @override
  String get adminFileTypeInvalid => 'Choose a .jsonl file.';

  @override
  String get adminFileTooLarge => 'The file must be 20 MiB or smaller.';

  @override
  String get adminUpload => 'Upload';

  @override
  String get adminUploadProgress => 'Uploading file';

  @override
  String get adminStatus => 'Status';

  @override
  String get adminTotalDocuments => 'Total documents';

  @override
  String get adminProcessedDocuments => 'Processed';

  @override
  String get adminFailedDocuments => 'Failed';

  @override
  String get adminErrorDetails => 'Error details';

  @override
  String get adminRetryPolling => 'Retry status check';

  @override
  String get adminIngestionQueued => 'Ingestion job accepted.';

  @override
  String get adminStatusPending => 'Pending';

  @override
  String get adminStatusProcessing => 'Processing';

  @override
  String get adminStatusCompleted => 'Completed';

  @override
  String get adminStatusFailed => 'Failed';

  @override
  String get chatAssistant => 'Assistant';

  @override
  String get adminEmbeddingOperation => 'Embedding';

  @override
  String get adminGenerationOperation => 'Generation';

  @override
  String get adminSummarizationOperation => 'Summarization';

  @override
  String get adminPositiveFeedbackRatio => 'Positive feedback ratio';
}
