import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/brand_mark.dart';
import '../../../l10n/app_localizations.dart';
import '../application/chat_controller.dart';

class ConversationDrawer extends ConsumerWidget {
  const ConversationDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final chat = ref.watch(chatControllerProvider);
    final controller = ref.read(chatControllerProvider.notifier);

    Widget link(IconData icon, String label, String path) => ListTile(
          leading: Icon(icon),
          title: Text(label),
          onTap: () {
            final router = GoRouter.of(context);
            Navigator.of(context).pop();
            router.push(path);
          },
        );

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            ListTile(
              leading: const BrandMark(size: 36),
              title: Text(
                l10n.appName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.newChat),
                  onPressed: () {
                    controller.newChat();
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            ListTile(dense: true, title: Text(l10n.history)),
            Expanded(
              child: chat.conversations.isEmpty
                  ? SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Text(l10n.noHistory, textAlign: TextAlign.center),
                    )
                  : ListView(
                      children: [
                        for (final c in chat.conversations)
                          ListTile(
                            selected: c.id == chat.activeId,
                            title: Text(
                              c.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            onTap: () {
                              controller.open(c.id);
                              Navigator.of(context).pop();
                            },
                            trailing: IconButton(
                              tooltip: l10n.delete,
                              icon: const Icon(Icons.delete_outline_rounded),
                              onPressed: () => controller.delete(c.id),
                            ),
                          ),
                      ],
                    ),
            ),
            const Divider(),
            link(Icons.person_outline_rounded, l10n.profile, '/profile'),
            link(Icons.settings_outlined, l10n.settings, '/settings'),
          ],
        ),
      ),
    );
  }
}
