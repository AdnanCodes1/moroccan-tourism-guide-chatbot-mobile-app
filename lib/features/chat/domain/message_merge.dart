import 'message.dart';

List<Message> mergeMessagesById(
  List<Message> existing,
  List<Message> incoming,
) {
  final merged = <String, Message>{};
  for (final message in existing) {
    merged[message.id] = message;
  }
  for (final message in incoming) {
    merged[message.id] = message;
  }
  final result = merged.values.toList()
    ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  return result;
}
