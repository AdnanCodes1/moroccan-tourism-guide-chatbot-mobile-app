import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/core/l10n/generated/app_localizations.dart';
import 'package:mo_tourism_chatbot/features/chat/presentation/chat_controller.dart';
import 'package:mo_tourism_chatbot/features/chat/presentation/chat_home_screen.dart';

import 'phase2_widget_test_support.dart';

void main() {
  testWidgets('failed chat stays visible and retry asks before re-asking', (
    tester,
  ) async {
    final repository = FakeChatRepository()..failFirstSend = true;
    await tester.pumpWidget(
      await testApp(home: const ChatHomeScreen(), chatRepository: repository),
    );
    await tester.pumpAndSettle();

    final strings = AppLocalizations.of(
      tester.element(find.byType(ChatHomeScreen)),
    )!;
    final composer = find.byWidgetPredicate(
      (widget) =>
          widget is TextField &&
          widget.decoration?.hintText == strings.chatInputHint,
    );
    await tester.enterText(composer, 'Tell me about Fes');
    await tester.pump();
    expect(find.text('Tell me about Fes'), findsOneWidget);
    expect(
      tester.widget<TextField>(composer).controller!.text,
      'Tell me about Fes',
    );
    final beforeSend = ProviderScope.containerOf(
      tester.element(find.byType(ChatHomeScreen)),
    ).read(chatControllerProvider);
    expect(beforeSend.isSending, isFalse);
    expect(
      tester
          .widget<IconButton>(
            find.ancestor(
              of: find.byIcon(Icons.send),
              matching: find.byType(IconButton),
            ),
          )
          .onPressed,
      isNotNull,
    );
    await tester.tap(find.byTooltip(strings.chatSend));
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(ChatHomeScreen)),
    );
    expect(repository.sendCount, 1);
    expect(
      container.read(chatControllerProvider).failedQuestion,
      'Tell me about Fes',
    );
    expect(find.text('Tell me about Fes'), findsOneWidget);
    expect(find.text(strings.chatRetryNotice), findsWidgets);

    await tester.tap(find.text(strings.chatRetry));
    await tester.pumpAndSettle();
    expect(find.text(strings.chatReaskBody), findsOneWidget);

    await tester.tap(find.text(strings.chatReaskConfirm));
    await tester.pumpAndSettle();

    expect(repository.sendCount, 2);
    expect(find.text('Ait Benhaddou is a historic ksar.'), findsOneWidget);
  });
}
