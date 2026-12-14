import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

class MessageComposer extends StatelessWidget {
  const MessageComposer({
    super.key,
    required this.controller,
    required this.onSend,
  });

  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    void comingSoon() => ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.comingSoon)));

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              IconButton(
                tooltip: l10n.attach,
                icon: const Icon(Icons.add_rounded),
                onPressed: comingSoon,
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  minLines: 1,
                  maxLines: 5,
                  textInputAction: TextInputAction.newline,
                  decoration: InputDecoration(
                    hintText: l10n.inputHint,
                    border: InputBorder.none,
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.voice,
                icon: const Icon(Icons.mic_none_rounded),
                onPressed: comingSoon,
              ),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller,
                builder: (context, value, _) => IconButton.filled(
                  key: const Key('send'),
                  tooltip: l10n.send,
                  icon: const Icon(Icons.arrow_upward_rounded),
                  onPressed: value.text.trim().isEmpty ? null : onSend,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
