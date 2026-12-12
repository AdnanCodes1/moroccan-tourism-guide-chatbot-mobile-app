import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/core/l10n/generated/app_localizations.dart';
import 'package:mo_tourism_chatbot/features/chat/presentation/chat_home_screen.dart';
import 'package:mo_tourism_chatbot/features/conversations/domain/conversation.dart';

import 'phase2_widget_test_support.dart';

class _TrackingConversationRepository extends FakeConversationRepository {
  _TrackingConversationRepository()
    : super((_) async => conversationPage(const []));

  String? lastRenamedId;
  String? lastRenamedTitle;
  String currentTitle = 'Surfing spots';

  @override
  Future<Conversation> getById(String id) async => Conversation(
    id: id,
    title: currentTitle,
    createdAt: DateTime.utc(2026, 1, 1),
    updatedAt: DateTime.utc(2026, 1, 2),
  );

  @override
  Future<Conversation> rename(String id, String title) async {
    lastRenamedId = id;
    lastRenamedTitle = title;
    currentTitle = title;
    return Conversation(
      id: id,
      title: title,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 3),
    );
  }
}

void main() {
  testWidgets('active chat can be renamed from the top bar', (tester) async {
    final chatRepo = FakeChatRepository();
    final convRepo = _TrackingConversationRepository();

    await tester.pumpWidget(
      await testApp(
        home: const ChatHomeScreen(conversationId: 'conv-42'),
        chatRepository: chatRepo,
        conversationRepository: convRepo,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Surfing spots'), findsOneWidget);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();

    final strings = AppLocalizations.of(
      tester.element(find.byType(ChatHomeScreen)),
    )!;
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      ),
      'Atlantic surfing',
    );
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.widgetWithText(
          FilledButton,
          strings.conversationsRename,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(convRepo.lastRenamedId, 'conv-42');
    expect(convRepo.lastRenamedTitle, 'Atlantic surfing');
    expect(find.text('Atlantic surfing'), findsOneWidget);
  });
}
