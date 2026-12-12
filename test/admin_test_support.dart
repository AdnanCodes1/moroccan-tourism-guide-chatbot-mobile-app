import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mo_tourism_chatbot/core/l10n/generated/app_localizations.dart';
import 'package:mo_tourism_chatbot/features/admin/data/admin_repository.dart';
import 'package:mo_tourism_chatbot/features/admin/presentation/ingestion_controller.dart';
import 'package:mo_tourism_chatbot/features/auth/domain/user.dart';
import 'package:mo_tourism_chatbot/features/auth/presentation/session_controller.dart';

class AdminTestSessionController extends SessionController {
  @override
  SessionState build() => SessionState(
    isLoading: false,
    user: User(
      id: 'admin-id',
      username: 'admin',
      email: 'admin@example.com',
      roles: const ['ROLE_ADMIN'],
      createdAt: DateTime.utc(2024),
    ),
  );
}

Widget adminTestApp({
  required AdminRepository repository,
  required Widget home,
  Duration pollInterval = const Duration(seconds: 3),
}) => ProviderScope(
  overrides: [
    sessionControllerProvider.overrideWith(AdminTestSessionController.new),
    adminRepositoryProvider.overrideWithValue(repository),
    ingestionPollIntervalProvider.overrideWithValue(pollInterval),
  ],
  child: MaterialApp(
    locale: const Locale('en'),
    supportedLocales: const [Locale('en'), Locale('fr'), Locale('ar')],
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: home,
  ),
);
