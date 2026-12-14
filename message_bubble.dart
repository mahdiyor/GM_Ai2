import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/widgets/brand_mark.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/message.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isUser = message.role == MessageRole.user;
    final time = MaterialLocalizations.of(context)
        .formatTimeOfDay(TimeOfDay.fromDateTime(message.createdAt));
    const round = Radius.circular(20);
    const tight = Radius.circular(6);

    final bubble = Column(
      crossAxisAlignment:
          isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color:
                isUser ? scheme.primaryContainer : scheme.surfaceContainerHigh,
            borderRadius: BorderRadiusDirectional.only(
              topStart: round,
              topEnd: round,
              bottomStart: isUser ? round : tight,
              bottomEnd: isUser ? tight : round,
            ),
          ),
          child: SelectableText(
            message.content,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: isUser ? scheme.onPrimaryContainer : scheme.onSurface,
            ),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(time, style: theme.textTheme.labelSmall),
            IconButton(
              tooltip: l10n.copy,
              iconSize: 16,
              icon: const Icon(Icons.copy_rounded),
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: message.content));
                if (!context.mounted) return;
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(l10n.copied)));
              },
            ),
          ],
        ),
      ],
    );

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 12 * (1 - t)),
          child: child,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment:
              isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isUser) ...[
              const BrandMark(size: 28),
              const SizedBox(width: 8),
            ],
            if (isUser) const SizedBox(width: 48),
            Flexible(child: bubble),
            if (!isUser) const SizedBox(width: 24),
          ],
        ),
      ),
    );
  }
}
