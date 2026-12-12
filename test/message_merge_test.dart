import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/features/chat/domain/message.dart';
import 'package:mo_tourism_chatbot/features/chat/domain/message_merge.dart';

void main() {
  test(
    'merges by server id, replaces duplicates, and keeps oldest-first order',
    () {
      final old = DateTime.utc(2026, 1, 1);
      final later = old.add(const Duration(minutes: 1));
      final existing = [
        _message('1', 'old', old),
        _message('2', 'stale duplicate', later),
      ];
      final incoming = [
        _message('2', 'updated duplicate', later),
        _message('3', 'new', later.add(const Duration(minutes: 1))),
      ];

      final merged = mergeMessagesById(existing, incoming);

      expect(merged.map((message) => message.id), ['1', '2', '3']);
      expect(merged[1].content, 'updated duplicate');
    },
  );
}

Message _message(String id, String content, DateTime createdAt) => Message(
  id: id,
  conversationId: 'conversation',
  role: 'USER',
  content: content,
  createdAt: createdAt,
);
