import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Morocco Travel Assistant'**
  String get appTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get registerTitle;

  /// No description provided for @usernameOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Username or email'**
  String get usernameOrEmail;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get register;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get noAccount;

  /// No description provided for @hasAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get hasAccount;

  /// No description provided for @restoreSession.
  ///
  /// In en, this message translates to:
  /// **'Restoring your session…'**
  String get restoreSession;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @continueToLogin.
  ///
  /// In en, this message translates to:
  /// **'Continue to sign in'**
  String get continueToLogin;

  /// No description provided for @chatHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Morocco Travel Assistant'**
  String get chatHomeTitle;

  /// No description provided for @chatHomeBody.
  ///
  /// In en, this message translates to:
  /// **'Your account is ready. Chat features will be available here.'**
  String get chatHomeBody;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logout;

  /// No description provided for @adminTitle.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get adminTitle;

  /// No description provided for @validationUsername.
  ///
  /// In en, this message translates to:
  /// **'Username must be 3–50 characters and use only letters, numbers, dots, underscores, or hyphens.'**
  String get validationUsername;

  /// No description provided for @validationEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get validationEmail;

  /// No description provided for @validationPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must be 8–72 characters.'**
  String get validationPassword;

  /// No description provided for @failureValidation.
  ///
  /// In en, this message translates to:
  /// **'Check the information you entered and try again.'**
  String get failureValidation;

  /// No description provided for @failureUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session is invalid. Please sign in again.'**
  String get failureUnauthorized;

  /// No description provided for @failureForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to do that.'**
  String get failureForbidden;

  /// No description provided for @failureNotFound.
  ///
  /// In en, this message translates to:
  /// **'The requested resource could not be found.'**
  String get failureNotFound;

  /// No description provided for @failureConflict.
  ///
  /// In en, this message translates to:
  /// **'This request conflicts with existing data.'**
  String get failureConflict;

  /// No description provided for @failureNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not connect. Check your internet connection and try again.'**
  String get failureNetwork;

  /// No description provided for @failureTimeout.
  ///
  /// In en, this message translates to:
  /// **'The request took too long. Please try again.'**
  String get failureTimeout;

  /// No description provided for @failureServer.
  ///
  /// In en, this message translates to:
  /// **'The service is temporarily unavailable. Please try again.'**
  String get failureServer;

  /// No description provided for @failureUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get failureUnknown;

  /// No description provided for @chatNew.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get chatNew;

  /// No description provided for @chatHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get chatHistory;

  /// No description provided for @chatWelcome.
  ///
  /// In en, this message translates to:
  /// **'Ask a question to start exploring Morocco.'**
  String get chatWelcome;

  /// No description provided for @chatInputHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about travelling in Morocco…'**
  String get chatInputHint;

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get chatSend;

  /// No description provided for @chatFilters.
  ///
  /// In en, this message translates to:
  /// **'Optional filters'**
  String get chatFilters;

  /// No description provided for @chatDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination (optional)'**
  String get chatDestination;

  /// No description provided for @chatCategory.
  ///
  /// In en, this message translates to:
  /// **'Category (optional)'**
  String get chatCategory;

  /// No description provided for @chatLanguage.
  ///
  /// In en, this message translates to:
  /// **'Answer language (optional)'**
  String get chatLanguage;

  /// No description provided for @chatThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking…'**
  String get chatThinking;

  /// No description provided for @chatSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get chatSources;

  /// No description provided for @sourceDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get sourceDestination;

  /// No description provided for @sourceCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get sourceCategory;

  /// No description provided for @sourceScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get sourceScore;

  /// No description provided for @openSource.
  ///
  /// In en, this message translates to:
  /// **'Open source link'**
  String get openSource;

  /// No description provided for @chatRetryNotice.
  ///
  /// In en, this message translates to:
  /// **'Your message may have been saved on the server even though no answer was generated.'**
  String get chatRetryNotice;

  /// No description provided for @chatRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get chatRetry;

  /// No description provided for @chatReaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Message may already be saved'**
  String get chatReaskTitle;

  /// No description provided for @chatReaskBody.
  ///
  /// In en, this message translates to:
  /// **'The server may already have stored this question. Send it again anyway?'**
  String get chatReaskBody;

  /// No description provided for @chatReaskConfirm.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get chatReaskConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @feedbackPositive.
  ///
  /// In en, this message translates to:
  /// **'Helpful'**
  String get feedbackPositive;

  /// No description provided for @feedbackNegative.
  ///
  /// In en, this message translates to:
  /// **'Not helpful'**
  String get feedbackNegative;

  /// No description provided for @feedbackComment.
  ///
  /// In en, this message translates to:
  /// **'Comment (optional, up to 1000 characters)'**
  String get feedbackComment;

  /// No description provided for @feedbackSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit feedback'**
  String get feedbackSubmit;

  /// No description provided for @feedbackSent.
  ///
  /// In en, this message translates to:
  /// **'Feedback submitted.'**
  String get feedbackSent;

  /// No description provided for @feedbackAlreadySubmitted.
  ///
  /// In en, this message translates to:
  /// **'Feedback was already submitted for this answer.'**
  String get feedbackAlreadySubmitted;

  /// No description provided for @conversationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Conversation history'**
  String get conversationsTitle;

  /// No description provided for @conversationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet. Start a new chat.'**
  String get conversationsEmpty;

  /// No description provided for @conversationsNew.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get conversationsNew;

  /// No description provided for @conversationsRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get conversationsRename;

  /// No description provided for @conversationsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get conversationsDelete;

  /// No description provided for @conversationsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this conversation? This cannot be undone.'**
  String get conversationsDeleteConfirm;

  /// No description provided for @conversationsSummarize.
  ///
  /// In en, this message translates to:
  /// **'Summarize'**
  String get conversationsSummarize;

  /// No description provided for @conversationsSummary.
  ///
  /// In en, this message translates to:
  /// **'Conversation summary'**
  String get conversationsSummary;

  /// No description provided for @conversationsSummaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No summary is available.'**
  String get conversationsSummaryEmpty;

  /// No description provided for @conversationsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load conversations.'**
  String get conversationsLoadError;

  /// No description provided for @conversationsRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get conversationsRetry;

  /// No description provided for @conversationsRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Conversation title'**
  String get conversationsRenameTitle;

  /// No description provided for @conversationsRenameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a title with 1–200 characters.'**
  String get conversationsRenameInvalid;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileRoles.
  ///
  /// In en, this message translates to:
  /// **'Roles'**
  String get profileRoles;

  /// No description provided for @profileMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since {date}'**
  String profileMemberSince(String date);

  /// No description provided for @profileLogoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get profileLogoutConfirmTitle;

  /// No description provided for @profileLogoutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will sign you out of this device.'**
  String get profileLogoutConfirmBody;

  /// No description provided for @profileLogoutServerWarning.
  ///
  /// In en, this message translates to:
  /// **'You were signed out on this device, but the server could not confirm sign-out.'**
  String get profileLogoutServerWarning;

  /// No description provided for @roleUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get roleUser;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get roleAdmin;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeMode;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Use device setting'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @failureOpenSource.
  ///
  /// In en, this message translates to:
  /// **'Could not open this source. Please try again.'**
  String get failureOpenSource;

  /// No description provided for @adminPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Administrator tools are not included in this phase.'**
  String get adminPlaceholder;

  /// No description provided for @adminDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get adminDashboard;

  /// No description provided for @adminUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminUsers;

  /// No description provided for @adminConversations.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get adminConversations;

  /// No description provided for @adminFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get adminFeedback;

  /// No description provided for @adminAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get adminAnalytics;

  /// No description provided for @adminSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get adminSettings;

  /// No description provided for @adminDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get adminDocuments;

  /// No description provided for @adminIngestion.
  ///
  /// In en, this message translates to:
  /// **'Ingestion'**
  String get adminIngestion;

  /// No description provided for @adminSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get adminSearch;

  /// No description provided for @adminRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get adminRole;

  /// No description provided for @adminEnabledFilter.
  ///
  /// In en, this message translates to:
  /// **'Account status'**
  String get adminEnabledFilter;

  /// No description provided for @adminAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get adminAll;

  /// No description provided for @adminEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get adminEnabled;

  /// No description provided for @adminDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get adminDisabled;

  /// No description provided for @adminApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get adminApplyFilters;

  /// No description provided for @adminPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get adminPrevious;

  /// No description provided for @adminNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get adminNext;

  /// No description provided for @adminPage.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String adminPage(String page, String total);

  /// No description provided for @adminNoUsers.
  ///
  /// In en, this message translates to:
  /// **'No users match these filters.'**
  String get adminNoUsers;

  /// No description provided for @adminNoConversations.
  ///
  /// In en, this message translates to:
  /// **'No conversations match these filters.'**
  String get adminNoConversations;

  /// No description provided for @adminNoFeedback.
  ///
  /// In en, this message translates to:
  /// **'No feedback has been submitted.'**
  String get adminNoFeedback;

  /// No description provided for @adminNoDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents match these filters.'**
  String get adminNoDocuments;

  /// No description provided for @adminNoJobs.
  ///
  /// In en, this message translates to:
  /// **'No ingestion jobs yet.'**
  String get adminNoJobs;

  /// No description provided for @adminNoMessages.
  ///
  /// In en, this message translates to:
  /// **'This conversation has no messages.'**
  String get adminNoMessages;

  /// No description provided for @adminUserDetails.
  ///
  /// In en, this message translates to:
  /// **'User details'**
  String get adminUserDetails;

  /// No description provided for @adminUserId.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get adminUserId;

  /// No description provided for @adminCreatedAt.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get adminCreatedAt;

  /// No description provided for @adminLastLogin.
  ///
  /// In en, this message translates to:
  /// **'Last login'**
  String get adminLastLogin;

  /// No description provided for @adminConversationCount.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get adminConversationCount;

  /// No description provided for @adminMessageCount.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get adminMessageCount;

  /// No description provided for @adminEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable account'**
  String get adminEnable;

  /// No description provided for @adminDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable account'**
  String get adminDisable;

  /// No description provided for @adminChangeRoles.
  ///
  /// In en, this message translates to:
  /// **'Change roles'**
  String get adminChangeRoles;

  /// No description provided for @adminConfirmEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable this user account?'**
  String get adminConfirmEnable;

  /// No description provided for @adminConfirmDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable this user account?'**
  String get adminConfirmDisable;

  /// No description provided for @adminConfirmRoles.
  ///
  /// In en, this message translates to:
  /// **'Save the selected roles?'**
  String get adminConfirmRoles;

  /// No description provided for @adminSelfDisableBlocked.
  ///
  /// In en, this message translates to:
  /// **'You cannot disable your own account.'**
  String get adminSelfDisableBlocked;

  /// No description provided for @adminSelfRoleBlocked.
  ///
  /// In en, this message translates to:
  /// **'You cannot remove your own administrator role.'**
  String get adminSelfRoleBlocked;

  /// No description provided for @adminAtLeastOneRole.
  ///
  /// In en, this message translates to:
  /// **'Select at least one role.'**
  String get adminAtLeastOneRole;

  /// No description provided for @adminUserUpdated.
  ///
  /// In en, this message translates to:
  /// **'User updated.'**
  String get adminUserUpdated;

  /// No description provided for @adminFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get adminFrom;

  /// No description provided for @adminTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get adminTo;

  /// No description provided for @adminPickDate.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get adminPickDate;

  /// No description provided for @adminOpenMessages.
  ///
  /// In en, this message translates to:
  /// **'View messages'**
  String get adminOpenMessages;

  /// No description provided for @adminRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get adminRating;

  /// No description provided for @adminComment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get adminComment;

  /// No description provided for @adminPositive.
  ///
  /// In en, this message translates to:
  /// **'Positive'**
  String get adminPositive;

  /// No description provided for @adminNegative.
  ///
  /// In en, this message translates to:
  /// **'Negative'**
  String get adminNegative;

  /// No description provided for @adminTotalUsers.
  ///
  /// In en, this message translates to:
  /// **'Total users'**
  String get adminTotalUsers;

  /// No description provided for @adminActiveUsers.
  ///
  /// In en, this message translates to:
  /// **'Active users'**
  String get adminActiveUsers;

  /// No description provided for @adminTotalConversations.
  ///
  /// In en, this message translates to:
  /// **'Total conversations'**
  String get adminTotalConversations;

  /// No description provided for @adminTotalMessages.
  ///
  /// In en, this message translates to:
  /// **'Total messages'**
  String get adminTotalMessages;

  /// No description provided for @adminIndexedDocuments.
  ///
  /// In en, this message translates to:
  /// **'Indexed documents'**
  String get adminIndexedDocuments;

  /// No description provided for @adminIndexedChunks.
  ///
  /// In en, this message translates to:
  /// **'Indexed chunks'**
  String get adminIndexedChunks;

  /// No description provided for @adminMessagesPerDay.
  ///
  /// In en, this message translates to:
  /// **'Messages per day'**
  String get adminMessagesPerDay;

  /// No description provided for @adminConversationsPerDay.
  ///
  /// In en, this message translates to:
  /// **'Conversations per day'**
  String get adminConversationsPerDay;

  /// No description provided for @adminJobsByStatus.
  ///
  /// In en, this message translates to:
  /// **'Ingestion jobs by status'**
  String get adminJobsByStatus;

  /// No description provided for @adminPopularDestinations.
  ///
  /// In en, this message translates to:
  /// **'Popular destinations'**
  String get adminPopularDestinations;

  /// No description provided for @adminFrequentQuestions.
  ///
  /// In en, this message translates to:
  /// **'Frequent questions'**
  String get adminFrequentQuestions;

  /// No description provided for @adminLanguagesUsed.
  ///
  /// In en, this message translates to:
  /// **'Languages used'**
  String get adminLanguagesUsed;

  /// No description provided for @adminAiUsage.
  ///
  /// In en, this message translates to:
  /// **'AI usage'**
  String get adminAiUsage;

  /// No description provided for @adminOperation.
  ///
  /// In en, this message translates to:
  /// **'Operation'**
  String get adminOperation;

  /// No description provided for @adminModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get adminModel;

  /// No description provided for @adminRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get adminRequests;

  /// No description provided for @adminReportedRequests.
  ///
  /// In en, this message translates to:
  /// **'Reported requests'**
  String get adminReportedRequests;

  /// No description provided for @adminInputTokens.
  ///
  /// In en, this message translates to:
  /// **'Input tokens'**
  String get adminInputTokens;

  /// No description provided for @adminOutputTokens.
  ///
  /// In en, this message translates to:
  /// **'Output tokens'**
  String get adminOutputTokens;

  /// No description provided for @adminTotalTokens.
  ///
  /// In en, this message translates to:
  /// **'Total tokens'**
  String get adminTotalTokens;

  /// No description provided for @adminAverageLatency.
  ///
  /// In en, this message translates to:
  /// **'Average response latency'**
  String get adminAverageLatency;

  /// No description provided for @adminFailedRetrievals.
  ///
  /// In en, this message translates to:
  /// **'Failed retrievals'**
  String get adminFailedRetrievals;

  /// No description provided for @adminFailedGenerations.
  ///
  /// In en, this message translates to:
  /// **'Failed generations'**
  String get adminFailedGenerations;

  /// No description provided for @adminPositiveFeedback.
  ///
  /// In en, this message translates to:
  /// **'Positive feedback'**
  String get adminPositiveFeedback;

  /// No description provided for @adminNegativeFeedback.
  ///
  /// In en, this message translates to:
  /// **'Negative feedback'**
  String get adminNegativeFeedback;

  /// No description provided for @adminGenerationModel.
  ///
  /// In en, this message translates to:
  /// **'Generation model'**
  String get adminGenerationModel;

  /// No description provided for @adminEmbeddingModel.
  ///
  /// In en, this message translates to:
  /// **'Embedding model'**
  String get adminEmbeddingModel;

  /// No description provided for @adminEmbeddingDimensions.
  ///
  /// In en, this message translates to:
  /// **'Embedding dimensions'**
  String get adminEmbeddingDimensions;

  /// No description provided for @adminRetrievalTopK.
  ///
  /// In en, this message translates to:
  /// **'Retrieval top K'**
  String get adminRetrievalTopK;

  /// No description provided for @adminChunkTargetTokens.
  ///
  /// In en, this message translates to:
  /// **'Chunk target tokens'**
  String get adminChunkTargetTokens;

  /// No description provided for @adminChunkMaximumTokens.
  ///
  /// In en, this message translates to:
  /// **'Chunk maximum tokens'**
  String get adminChunkMaximumTokens;

  /// No description provided for @adminChunkOverlapTokens.
  ///
  /// In en, this message translates to:
  /// **'Chunk overlap tokens'**
  String get adminChunkOverlapTokens;

  /// No description provided for @adminSimilarityThreshold.
  ///
  /// In en, this message translates to:
  /// **'Similarity threshold'**
  String get adminSimilarityThreshold;

  /// No description provided for @adminDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get adminDestination;

  /// No description provided for @adminLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get adminLanguage;

  /// No description provided for @adminCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get adminCategory;

  /// No description provided for @adminDocumentType.
  ///
  /// In en, this message translates to:
  /// **'Document type'**
  String get adminDocumentType;

  /// No description provided for @adminChunkCount.
  ///
  /// In en, this message translates to:
  /// **'Chunks'**
  String get adminChunkCount;

  /// No description provided for @adminReindex.
  ///
  /// In en, this message translates to:
  /// **'Reindex'**
  String get adminReindex;

  /// No description provided for @adminDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get adminDelete;

  /// No description provided for @adminConfirmDeleteDocument.
  ///
  /// In en, this message translates to:
  /// **'Delete this document and its indexed chunks?'**
  String get adminConfirmDeleteDocument;

  /// No description provided for @adminReindexComplete.
  ///
  /// In en, this message translates to:
  /// **'Reindex complete: {count} chunks indexed.'**
  String adminReindexComplete(String count);

  /// No description provided for @adminPickJsonl.
  ///
  /// In en, this message translates to:
  /// **'Select a .jsonl file'**
  String get adminPickJsonl;

  /// No description provided for @adminFileTypeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a .jsonl file.'**
  String get adminFileTypeInvalid;

  /// No description provided for @adminFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file must be 20 MiB or smaller.'**
  String get adminFileTooLarge;

  /// No description provided for @adminUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get adminUpload;

  /// No description provided for @adminUploadProgress.
  ///
  /// In en, this message translates to:
  /// **'Uploading file'**
  String get adminUploadProgress;

  /// No description provided for @adminStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get adminStatus;

  /// No description provided for @adminTotalDocuments.
  ///
  /// In en, this message translates to:
  /// **'Total documents'**
  String get adminTotalDocuments;

  /// No description provided for @adminProcessedDocuments.
  ///
  /// In en, this message translates to:
  /// **'Processed'**
  String get adminProcessedDocuments;

  /// No description provided for @adminFailedDocuments.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get adminFailedDocuments;

  /// No description provided for @adminErrorDetails.
  ///
  /// In en, this message translates to:
  /// **'Error details'**
  String get adminErrorDetails;

  /// No description provided for @adminRetryPolling.
  ///
  /// In en, this message translates to:
  /// **'Retry status check'**
  String get adminRetryPolling;

  /// No description provided for @adminIngestionQueued.
  ///
  /// In en, this message translates to:
  /// **'Ingestion job accepted.'**
  String get adminIngestionQueued;

  /// No description provided for @adminStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get adminStatusPending;

  /// No description provided for @adminStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get adminStatusProcessing;

  /// No description provided for @adminStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get adminStatusCompleted;

  /// No description provided for @adminStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get adminStatusFailed;

  /// No description provided for @chatAssistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get chatAssistant;

  /// No description provided for @adminEmbeddingOperation.
  ///
  /// In en, this message translates to:
  /// **'Embedding'**
  String get adminEmbeddingOperation;

  /// No description provided for @adminGenerationOperation.
  ///
  /// In en, this message translates to:
  /// **'Generation'**
  String get adminGenerationOperation;

  /// No description provided for @adminSummarizationOperation.
  ///
  /// In en, this message translates to:
  /// **'Summarization'**
  String get adminSummarizationOperation;

  /// No description provided for @adminPositiveFeedbackRatio.
  ///
  /// In en, this message translates to:
  /// **'Positive feedback ratio'**
  String get adminPositiveFeedbackRatio;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
