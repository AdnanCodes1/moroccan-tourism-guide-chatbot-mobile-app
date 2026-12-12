import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/core/l10n/generated/app_localizations.dart';
import 'package:mo_tourism_chatbot/core/network/failures.dart';
import 'package:mo_tourism_chatbot/features/conversations/domain/conversation.dart';
import 'package:mo_tourism_chatbot/features/conversations/presentation/conversation_history_screen.dart';

import 'phase2_widget_test_support.dart';

void main() {
  testWidgets('history shows its empty state', (tester) async {
    final repository = FakeConversationRepository(
      (_) async => conversationPage(const []),
    );
    await tester.pumpWidget(
      await testApp(
        home: const ConversationHistoryScreen(),
        conversationRepository: repository,
      ),
    );
    await tester.pumpAndSettle();

    final strings = AppLocalizations.of(
      tester.element(find.byType(ConversationHistoryScreen)),
    )!;
    expect(find.text(strings.conversationsEmpty), findsOneWidget);
  });

  testWidgets('history displays loaded conversations', (tester) async {
    final repository = FakeConversationRepository(
      (_) async => conversationPage([
        Conversation(
          id: 'one',
          title: 'Weekend in Marrakech',
          createdAt: DateTime.utc(2026, 1, 1),
          updatedAt: DateTime.utc(2026, 1, 2),
        ),
      ]),
    );
    await tester.pumpWidget(
      await testApp(
        home: const ConversationHistoryScreen(),
        conversationRepository: repository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Weekend in Marrakech'), findsOneWidget);
  });

  testWidgets('history error has a retry that can recover', (tester) async {
    var attempts = 0;
    final repository = FakeConversationRepository((_) async {
      attempts++;
      if (attempts == 1) {
        throw const AppFailure(FailureKind.network);
      }
      return conversationPage([
        Conversation(
          id: 'one',
          title: 'Recovered history',
          createdAt: DateTime.utc(2026, 1, 1),
          updatedAt: DateTime.utc(2026, 1, 2),
        ),
      ]);
    });
    await tester.pumpWidget(
      await testApp(
        home: const ConversationHistoryScreen(),
        conversationRepository: repository,
      ),
    );
    await tester.pumpAndSettle();

    final strings = AppLocalizations.of(
      tester.element(find.byType(ConversationHistoryScreen)),
    )!;
    expect(find.text(strings.failureNetwork), findsOneWidget);
    await tester.tap(find.text(strings.conversationsRetry));
    await tester.pumpAndSettle();
    expect(find.text('Recovered history'), findsOneWidget);
  });
}
