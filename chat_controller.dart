import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/conversation.dart';
import '../domain/message.dart';

class ChatState {
  const ChatState({this.conversations = const [], this.activeId});

  final List<Conversation> conversations;

  /// null means a new, still empty chat.
  final String? activeId;

  Conversation? get active {
    for (final c in conversations) {
      if (c.id == activeId) return c;
    }
    return null;
  }
}

/// Holds chats in memory. Persistence and AI replies arrive in Phase 4.
class ChatController extends Notifier<ChatState> {
  int _lastId = 0;

  String _nextId() => '${++_lastId}';

  @override
  ChatState build() => const ChatState();

  void send(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return;
    final message = Message(
      id: _nextId(),
      role: MessageRole.user,
      content: text,
      createdAt: DateTime.now(),
    );
    final current = state.active;
    final updated = current?.add(message) ??
        Conversation(
          id: _nextId(),
          title: String.fromCharCodes(text.runes.take(40)),
          messages: [message],
        );
    state = ChatState(
      conversations: [
        updated,
        ...state.conversations.where((c) => c.id != updated.id),
      ],
      activeId: updated.id,
    );
  }

  void newChat() => state = ChatState(conversations: state.conversations);

  void open(String id) =>
      state = ChatState(conversations: state.conversations, activeId: id);

  void delete(String id) {
    state = ChatState(
      conversations: state.conversations.where((c) => c.id != id).toList(),
      activeId: state.activeId == id ? null : state.activeId,
    );
  }
}

final chatControllerProvider =
    NotifierProvider<ChatController, ChatState>(ChatController.new);
