import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/preferences.dart';
import '../../core/widgets/brand_mark.dart';
import '../../core/widgets/page_body.dart';
import '../../l10n/app_localizations.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late final _name = TextEditingController(
    text: ref.read(preferencesProvider).getString('displayName') ?? '',
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final message = AppLocalizations.of(context).saved;
    final messenger = ScaffoldMessenger.of(context);
    await ref
        .read(preferencesProvider)
        .setString('displayName', _name.text.trim());
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.profile)),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Center(child: BrandMark(size: 88)),
            const SizedBox(height: 24),
            TextField(
              controller: _name,
              maxLength: 40,
              decoration: InputDecoration(
                labelText: l10n.displayName,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(onPressed: _save, child: Text(l10n.save)),
            const SizedBox(height: 12),
            Text(l10n.localProfile, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
