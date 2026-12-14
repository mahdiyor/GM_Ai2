import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/page_body.dart';
import '../../../l10n/app_localizations.dart';
import '../application/settings_providers.dart';

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selected = ref.watch(localeProvider)?.languageCode;
    // Language names are shown in their own language.
    final options = <(String?, String)>[
      (null, l10n.system),
      ('fa', 'فارسی'),
      ('en', 'English'),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.language)),
      body: PageBody(
        child: ListView(
          children: [
            for (final (code, label) in options)
              ListTile(
                title: Text(label),
                selected: code == selected,
                trailing:
                    code == selected ? const Icon(Icons.check_rounded) : null,
                onTap: () => ref
                    .read(localeProvider.notifier)
                    .select(code == null ? null : Locale(code)),
              ),
          ],
        ),
      ),
    );
  }
}
