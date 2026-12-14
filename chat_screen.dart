import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/brand_mark.dart';
import '../../../core/widgets/page_body.dart';
import '../../../l10n/app_localizations.dart';
import '../application/chat_controller.dart';
import 'conversation_drawer.dart';
import 'message_bubble.dart';
import 'message_composer.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    ref.read(chatControllerProvider.notifier).send(_input.text);
    _input.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final messages =
        ref.watch(chatControllerProvider).active?.messages ?? const [];

    return Scaffold(
      drawer: const ConversationDrawer(),
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          IconButton(
            tooltip: l10n.newChat,
            icon: const Icon(Icons.edit_square),
            onPressed: () =>
                ref.read(chatControllerProvider.notifier).newChat(),
          ),
        ],
      ),
      body: PageBody(
        child: Column(
          children: [
            Expanded(
              child: messages.isEmpty
                  ? Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            const BrandMark(size: 80),
                            const SizedBox(height: 20),
                            Text(
                              l10n.greeting,
                              style: theme.textTheme.headlineSmall,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              alignment: WrapAlignment.center,
                              children: [
                                for (final s in [
                                  l10n.suggest1,
                                  l10n.suggest2,
                                  l10n.suggest3,
                                ])
                                  ActionChip(
                                    label: Text(s),
                                    onPressed: () => _input.text = s,
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      reverse: true,
                      padding: const EdgeInsets.all(12),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final message = messages[messages.length - 1 - index];
                        return MessageBubble(
                          key: ValueKey(message.id),
                          message: message,
                        );
                      },
                    ),
            ),
            // A status line, deliberately not styled as an AI message.
            if (messages.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  l10n.notConnected,
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ),
            MessageComposer(controller: _input, onSend: _send),
          ],
        ),
      ),
    );
  }
}
