import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/page_body.dart';
import '../../../l10n/app_localizations.dart';
import '../application/settings_providers.dart';

class ThemeScreen extends ConsumerWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selected = ref.watch(themeModeProvider);
    final options = [
      (ThemeMode.system, l10n.system, Icons.brightness_auto_rounded),
      (ThemeMode.light, l10n.light, Icons.light_mode_rounded),
      (ThemeMode.dark, l10n.dark, Icons.dark_mode_rounded),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.theme)),
      body: PageBody(
        child: ListView(
          children: [
            for (final (mode, label, icon) in options)
              ListTile(
                leading: Icon(icon),
                title: Text(label),
                selected: mode == selected,
                trailing:
                    mode == selected ? const Icon(Icons.check_rounded) : null,
                onTap: () =>
                    ref.read(themeModeProvider.notifier).select(mode),
              ),
          ],
        ),
      ),
    );
  }
}
