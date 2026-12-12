// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مساعد السفر في المغرب';

  @override
  String get language => 'اللغة';

  @override
  String get loginTitle => 'مرحبًا بعودتك';

  @override
  String get registerTitle => 'أنشئ حسابك';

  @override
  String get usernameOrEmail => 'اسم المستخدم أو البريد الإلكتروني';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get noAccount => 'جديد هنا؟ أنشئ حسابًا';

  @override
  String get hasAccount => 'لديك حساب بالفعل؟ سجّل الدخول';

  @override
  String get restoreSession => 'جارٍ استعادة جلستك…';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get continueToLogin => 'متابعة إلى تسجيل الدخول';

  @override
  String get chatHomeTitle => 'مساعد السفر في المغرب';

  @override
  String get chatHomeBody => 'حسابك جاهز. ستتوفر المحادثة هنا قريبًا.';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get adminTitle => 'المشرف';

  @override
  String get validationUsername =>
      'يجب أن يتكون اسم المستخدم من 3 إلى 50 حرفًا، ويسمح بالحروف والأرقام والنقطة والشرطة والشرطة السفلية.';

  @override
  String get validationEmail => 'أدخل عنوان بريد إلكتروني صالحًا.';

  @override
  String get validationPassword =>
      'يجب أن تتكون كلمة المرور من 8 إلى 72 حرفًا.';

  @override
  String get failureValidation =>
      'تحقق من المعلومات التي أدخلتها ثم أعد المحاولة.';

  @override
  String get failureUnauthorized =>
      'جلستك غير صالحة. يرجى تسجيل الدخول مجددًا.';

  @override
  String get failureForbidden => 'ليس لديك إذن لتنفيذ ذلك.';

  @override
  String get failureNotFound => 'تعذر العثور على العنصر المطلوب.';

  @override
  String get failureConflict => 'يتعارض هذا الطلب مع بيانات موجودة.';

  @override
  String get failureNetwork =>
      'تعذر الاتصال. تحقق من اتصال الإنترنت ثم أعد المحاولة.';

  @override
  String get failureTimeout =>
      'استغرق الطلب وقتًا طويلًا. يرجى المحاولة مجددًا.';

  @override
  String get failureServer => 'الخدمة غير متاحة مؤقتًا. يرجى المحاولة مجددًا.';

  @override
  String get failureUnknown => 'حدث خطأ ما. يرجى المحاولة مجددًا.';

  @override
  String get chatNew => 'محادثة جديدة';

  @override
  String get chatHistory => 'سجل المحادثات';

  @override
  String get chatWelcome => 'اطرح سؤالًا لبدء استكشاف المغرب.';

  @override
  String get chatInputHint => 'اسأل عن السفر في المغرب…';

  @override
  String get chatSend => 'إرسال الرسالة';

  @override
  String get chatFilters => 'خيارات إضافية';

  @override
  String get chatDestination => 'الوجهة (اختياري)';

  @override
  String get chatCategory => 'الفئة (اختياري)';

  @override
  String get chatLanguage => 'لغة الإجابة (اختياري)';

  @override
  String get chatThinking => 'جارٍ التفكير…';

  @override
  String get chatSources => 'المصادر';

  @override
  String get sourceDestination => 'الوجهة';

  @override
  String get sourceCategory => 'الفئة';

  @override
  String get sourceScore => 'النتيجة';

  @override
  String get openSource => 'فتح رابط المصدر';

  @override
  String get chatRetryNotice =>
      'قد تكون رسالتك قد حُفظت على الخادم رغم عدم إنشاء إجابة.';

  @override
  String get chatRetry => 'إعادة المحاولة';

  @override
  String get chatReaskTitle => 'قد تكون الرسالة محفوظة بالفعل';

  @override
  String get chatReaskBody =>
      'ربما حفظ الخادم هذا السؤال بالفعل. هل تريد إرساله مرة أخرى؟';

  @override
  String get chatReaskConfirm => 'إرسال مرة أخرى';

  @override
  String get cancel => 'إلغاء';

  @override
  String get feedbackPositive => 'مفيد';

  @override
  String get feedbackNegative => 'غير مفيد';

  @override
  String get feedbackComment => 'تعليق (اختياري، حتى 1000 حرف)';

  @override
  String get feedbackSubmit => 'إرسال الملاحظات';

  @override
  String get feedbackSent => 'تم إرسال الملاحظات.';

  @override
  String get feedbackAlreadySubmitted =>
      'تم إرسال ملاحظات لهذه الإجابة من قبل.';

  @override
  String get conversationsTitle => 'سجل المحادثات';

  @override
  String get conversationsEmpty => 'لا توجد محادثات بعد. ابدأ محادثة جديدة.';

  @override
  String get conversationsNew => 'محادثة جديدة';

  @override
  String get conversationsRename => 'إعادة التسمية';

  @override
  String get conversationsDelete => 'حذف';

  @override
  String get conversationsDeleteConfirm =>
      'هل تريد حذف هذه المحادثة؟ لا يمكن التراجع عن ذلك.';

  @override
  String get conversationsSummarize => 'تلخيص';

  @override
  String get conversationsSummary => 'ملخص المحادثة';

  @override
  String get conversationsSummaryEmpty => 'لا يتوفر ملخص.';

  @override
  String get conversationsLoadError => 'تعذر تحميل المحادثات.';

  @override
  String get conversationsRetry => 'إعادة المحاولة';

  @override
  String get conversationsRenameTitle => 'عنوان المحادثة';

  @override
  String get conversationsRenameInvalid =>
      'أدخل عنوانًا من حرف واحد إلى 200 حرف.';

  @override
  String get moreOptions => 'المزيد من الخيارات';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileRoles => 'الأدوار';

  @override
  String profileMemberSince(String date) {
    return 'عضو منذ $date';
  }

  @override
  String get profileLogoutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get profileLogoutConfirmBody => 'سيتم تسجيل خروجك من هذا الجهاز.';

  @override
  String get profileLogoutServerWarning =>
      'تم تسجيل خروجك من هذا الجهاز، لكن تعذر على الخادم تأكيد تسجيل الخروج.';

  @override
  String get roleUser => 'مستخدم';

  @override
  String get roleAdmin => 'مشرف';

  @override
  String get themeMode => 'المظهر';

  @override
  String get themeSystem => 'إعداد الجهاز';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get failureOpenSource =>
      'تعذر فتح هذا المصدر. يرجى المحاولة مرة أخرى.';

  @override
  String get adminPlaceholder => 'أدوات المشرف غير متاحة في هذه المرحلة.';

  @override
  String get adminDashboard => 'لوحة المعلومات';

  @override
  String get adminUsers => 'المستخدمون';

  @override
  String get adminConversations => 'المحادثات';

  @override
  String get adminFeedback => 'التقييمات';

  @override
  String get adminAnalytics => 'التحليلات';

  @override
  String get adminSettings => 'الإعدادات';

  @override
  String get adminDocuments => 'المستندات';

  @override
  String get adminIngestion => 'الفهرسة';

  @override
  String get adminSearch => 'بحث';

  @override
  String get adminRole => 'الدور';

  @override
  String get adminEnabledFilter => 'حالة الحساب';

  @override
  String get adminAll => 'الكل';

  @override
  String get adminEnabled => 'مفعّل';

  @override
  String get adminDisabled => 'معطّل';

  @override
  String get adminApplyFilters => 'تطبيق عوامل التصفية';

  @override
  String get adminPrevious => 'السابق';

  @override
  String get adminNext => 'التالي';

  @override
  String adminPage(String page, String total) {
    return 'الصفحة $page من $total';
  }

  @override
  String get adminNoUsers => 'لا يوجد مستخدمون يطابقون عوامل التصفية.';

  @override
  String get adminNoConversations => 'لا توجد محادثات تطابق عوامل التصفية.';

  @override
  String get adminNoFeedback => 'لم يتم إرسال أي تقييم بعد.';

  @override
  String get adminNoDocuments => 'لا توجد مستندات تطابق عوامل التصفية.';

  @override
  String get adminNoJobs => 'لا توجد مهام فهرسة بعد.';

  @override
  String get adminNoMessages => 'لا تحتوي هذه المحادثة على رسائل.';

  @override
  String get adminUserDetails => 'تفاصيل المستخدم';

  @override
  String get adminUserId => 'معرّف المستخدم';

  @override
  String get adminCreatedAt => 'تاريخ الإنشاء';

  @override
  String get adminLastLogin => 'آخر تسجيل دخول';

  @override
  String get adminConversationCount => 'المحادثات';

  @override
  String get adminMessageCount => 'الرسائل';

  @override
  String get adminEnable => 'تفعيل الحساب';

  @override
  String get adminDisable => 'تعطيل الحساب';

  @override
  String get adminChangeRoles => 'تغيير الأدوار';

  @override
  String get adminConfirmEnable => 'هل تريد تفعيل حساب هذا المستخدم؟';

  @override
  String get adminConfirmDisable => 'هل تريد تعطيل حساب هذا المستخدم؟';

  @override
  String get adminConfirmRoles => 'هل تريد حفظ الأدوار المحددة؟';

  @override
  String get adminSelfDisableBlocked => 'لا يمكنك تعطيل حسابك.';

  @override
  String get adminSelfRoleBlocked => 'لا يمكنك إزالة دور المشرف من حسابك.';

  @override
  String get adminAtLeastOneRole => 'اختر دورًا واحدًا على الأقل.';

  @override
  String get adminUserUpdated => 'تم تحديث المستخدم.';

  @override
  String get adminFrom => 'من';

  @override
  String get adminTo => 'إلى';

  @override
  String get adminPickDate => 'اختيار تاريخ';

  @override
  String get adminOpenMessages => 'عرض الرسائل';

  @override
  String get adminRating => 'التقييم';

  @override
  String get adminComment => 'التعليق';

  @override
  String get adminPositive => 'إيجابي';

  @override
  String get adminNegative => 'سلبي';

  @override
  String get adminTotalUsers => 'إجمالي المستخدمين';

  @override
  String get adminActiveUsers => 'المستخدمون النشطون';

  @override
  String get adminTotalConversations => 'إجمالي المحادثات';

  @override
  String get adminTotalMessages => 'إجمالي الرسائل';

  @override
  String get adminIndexedDocuments => 'المستندات المفهرسة';

  @override
  String get adminIndexedChunks => 'المقاطع المفهرسة';

  @override
  String get adminMessagesPerDay => 'الرسائل يوميًا';

  @override
  String get adminConversationsPerDay => 'المحادثات يوميًا';

  @override
  String get adminJobsByStatus => 'مهام الفهرسة حسب الحالة';

  @override
  String get adminPopularDestinations => 'الوجهات الشائعة';

  @override
  String get adminFrequentQuestions => 'الأسئلة المتكررة';

  @override
  String get adminLanguagesUsed => 'اللغات المستخدمة';

  @override
  String get adminAiUsage => 'استخدام الذكاء الاصطناعي';

  @override
  String get adminOperation => 'العملية';

  @override
  String get adminModel => 'النموذج';

  @override
  String get adminRequests => 'الطلبات';

  @override
  String get adminReportedRequests => 'الطلبات المبلّغ عنها';

  @override
  String get adminInputTokens => 'رموز الإدخال';

  @override
  String get adminOutputTokens => 'رموز الإخراج';

  @override
  String get adminTotalTokens => 'إجمالي الرموز';

  @override
  String get adminAverageLatency => 'متوسط زمن الاستجابة';

  @override
  String get adminFailedRetrievals => 'عمليات الاسترجاع الفاشلة';

  @override
  String get adminFailedGenerations => 'عمليات الإنشاء الفاشلة';

  @override
  String get adminPositiveFeedback => 'التقييمات الإيجابية';

  @override
  String get adminNegativeFeedback => 'التقييمات السلبية';

  @override
  String get adminGenerationModel => 'نموذج التوليد';

  @override
  String get adminEmbeddingModel => 'نموذج التضمين';

  @override
  String get adminEmbeddingDimensions => 'أبعاد التضمين';

  @override
  String get adminRetrievalTopK => 'الحد الأعلى للاسترجاع';

  @override
  String get adminChunkTargetTokens => 'عدد الرموز المستهدف للمقطع';

  @override
  String get adminChunkMaximumTokens => 'الحد الأقصى لرموز المقطع';

  @override
  String get adminChunkOverlapTokens => 'تداخل المقاطع';

  @override
  String get adminSimilarityThreshold => 'حد التشابه';

  @override
  String get adminDestination => 'الوجهة';

  @override
  String get adminLanguage => 'اللغة';

  @override
  String get adminCategory => 'الفئة';

  @override
  String get adminDocumentType => 'نوع المستند';

  @override
  String get adminChunkCount => 'المقاطع';

  @override
  String get adminReindex => 'إعادة الفهرسة';

  @override
  String get adminDelete => 'حذف';

  @override
  String get adminConfirmDeleteDocument =>
      'هل تريد حذف هذا المستند ومقاطعه المفهرسة؟';

  @override
  String adminReindexComplete(String count) {
    return 'اكتملت إعادة الفهرسة: تم فهرسة $count مقطعًا.';
  }

  @override
  String get adminPickJsonl => 'اختيار ملف .jsonl';

  @override
  String get adminFileTypeInvalid => 'اختر ملفًا بامتداد .jsonl.';

  @override
  String get adminFileTooLarge => 'يجب ألا يتجاوز حجم الملف 20 ميبي بايت.';

  @override
  String get adminUpload => 'رفع';

  @override
  String get adminUploadProgress => 'جارٍ رفع الملف';

  @override
  String get adminStatus => 'الحالة';

  @override
  String get adminTotalDocuments => 'إجمالي المستندات';

  @override
  String get adminProcessedDocuments => 'تمت معالجتها';

  @override
  String get adminFailedDocuments => 'فشلت';

  @override
  String get adminErrorDetails => 'تفاصيل الأخطاء';

  @override
  String get adminRetryPolling => 'إعادة محاولة التحقق من الحالة';

  @override
  String get adminIngestionQueued => 'تم قبول مهمة الفهرسة.';

  @override
  String get adminStatusPending => 'قيد الانتظار';

  @override
  String get adminStatusProcessing => 'قيد المعالجة';

  @override
  String get adminStatusCompleted => 'مكتملة';

  @override
  String get adminStatusFailed => 'فشلت';

  @override
  String get chatAssistant => 'المساعد';

  @override
  String get adminEmbeddingOperation => 'التضمين';

  @override
  String get adminGenerationOperation => 'التوليد';

  @override
  String get adminSummarizationOperation => 'التلخيص';

  @override
  String get adminPositiveFeedbackRatio => 'نسبة التقييمات الإيجابية';
}
