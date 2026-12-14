import 'message.dart';

abstract interface class ChatRepository {
  /// Emits text chunks as they arrive. Failures are stream errors.
  Stream<String> streamReply(List<Message> history);
}
