import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/core/l10n/generated/app_localizations.dart';
import 'package:mo_tourism_chatbot/core/l10n/locale_controller.dart';
import 'package:mo_tourism_chatbot/core/theme/app_theme.dart';
import 'package:mo_tourism_chatbot/features/auth/domain/user.dart';
import 'package:mo_tourism_chatbot/features/auth/presentation/session_controller.dart';
import 'package:mo_tourism_chatbot/features/profile/presentation/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ProfileSessionController extends SessionController {
  bool logoutCalled = false;

  @override
  SessionState build() => SessionState(
    isLoading: false,
    user: User(
      id: 'profile-user',
      username: 'atlas_traveler',
      email: 'atlas@example.com',
      roles: const ['ROLE_USER'],
      createdAt: DateTime.utc(2024, 3, 10),
    ),
  );

  @override
  Future<void> logout() async {
    logoutCalled = true;
    state = const SessionState(isLoading: false);
  }
}

Future<Widget> _profileApp(
  _ProfileSessionController sessionController, {
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  return ProviderScope(
    overrides: [
      sessionControllerProvider.overrideWith(() => sessionController),
      sharedPreferencesProvider.overrideWithValue(preferences),
    ],
    child: MaterialApp(
      locale: locale,
      supportedLocales: const [Locale('en'), Locale('fr'), Locale('ar')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: const ProfileScreen(),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('profile presents account details and confirms logout', (
    tester,
  ) async {
    final controller = _ProfileSessionController();
    await tester.pumpWidget(await _profileApp(controller));

    expect(find.text('atlas_traveler'), findsOneWidget);
    expect(find.text('atlas@example.com'), findsOneWidget);
    expect(find.text('User'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.textContaining('Member since'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Sign out?'), findsOneWidget);
    expect(controller.logoutCalled, isFalse);

    await tester.tap(find.widgetWithText(FilledButton, 'Sign out').last);
    await tester.pumpAndSettle();
    expect(controller.logoutCalled, isTrue);
  });

  testWidgets('profile remains usable in Arabic at 1.5x text scale', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      await _profileApp(
        _ProfileSessionController(),
        locale: const Locale('ar'),
        textScale: 1.5,
      ),
    );
    await tester.pumpAndSettle();

    expect(
      Directionality.of(tester.element(find.byType(ProfileScreen))),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
    expect(find.text('atlas_traveler'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('تسجيل الخروج'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('theme choice is saved from the profile screen', (tester) async {
    await tester.pumpWidget(await _profileApp(_ProfileSessionController()));
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(DropdownButton<ThemeMode>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark').last);
    await tester.pumpAndSettle();

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('app_theme_mode'), 'dark');
  });
}
