import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/page_body.dart';
import '../../../l10n/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    Widget link(IconData icon, String label, String path) => ListTile(
          leading: Icon(icon),
          title: Text(label),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => context.push(path),
        );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: PageBody(
        child: ListView(
          children: [
            link(Icons.language_rounded, l10n.language, '/settings/language'),
            link(Icons.contrast_rounded, l10n.theme, '/settings/theme'),
            link(Icons.person_outline_rounded, l10n.profile, '/profile'),
            link(Icons.info_outline_rounded, l10n.about, '/about'),
          ],
        ),
      ),
    );
  }
}
