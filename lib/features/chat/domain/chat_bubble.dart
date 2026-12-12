import 'message.dart';
import 'source.dart';

class ChatBubble {
  const ChatBubble({
    required this.id,
    required this.role,
    required this.content,
    required this.createdAt,
    this.serverId,
    this.sources = const [],
    this.isFailed = false,
    this.isTemporary = false,
  });

  factory ChatBubble.fromMessage(Message message) => ChatBubble(
    id: message.id,
    serverId: message.id,
    role: message.role,
    content: message.content,
    createdAt: message.createdAt,
    sources: message.sources,
  );

  final String id;
  final String? serverId;
  final String role;
  final String content;
  final DateTime createdAt;
  final List<Source> sources;
  final bool isFailed;
  final bool isTemporary;

  ChatBubble copyWith({
    String? serverId,
    List<Source>? sources,
    bool? isFailed,
    bool? isTemporary,
  }) => ChatBubble(
    id: id,
    serverId: serverId ?? this.serverId,
    role: role,
    content: content,
    createdAt: createdAt,
    sources: sources ?? this.sources,
    isFailed: isFailed ?? this.isFailed,
    isTemporary: isTemporary ?? this.isTemporary,
  );
}
