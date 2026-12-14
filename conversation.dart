import 'message.dart';

class Conversation {
  const Conversation({
    required this.id,
    required this.title,
    required this.messages,
  });

  final String id;
  final String title;
  final List<Message> messages;

  Conversation add(Message message) => Conversation(
        id: id,
        title: title,
        messages: [...messages, message],
      );
}
