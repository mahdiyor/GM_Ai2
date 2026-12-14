import 'package:flutter/material.dart';

import '../../../core/widgets/brand_mark.dart';
import '../../../core/widgets/page_body.dart';
import '../../../l10n/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.about)),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Center(child: BrandMark(size: 96)),
            const SizedBox(height: 16),
            Text(
              '${l10n.appName} 0.2.0',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(l10n.aboutBody, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
