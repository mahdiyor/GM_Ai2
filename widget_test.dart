import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gm_ai/app.dart';
import 'package:gm_ai/core/config/app_config.dart';
import 'package:gm_ai/core/storage/preferences.dart';
import 'package:gm_ai/features/chat/application/chat_controller.dart';
import 'package:gm_ai/features/chat/domain/message.dart';
import 'package:gm_ai/features/settings/application/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> pumpApp(
  WidgetTester tester, [
  Map<String, Object> saved = const {},
]) async {
  tester.view.physicalSize = const Size(360, 720);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(saved);
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [preferencesProvider.overrideWithValue(preferences)],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const GmAiApp()),
  );
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('first launch shows onboarding, then chat', (tester) async {
    await pumpApp(tester, {'locale': 'en'});
    expect(find.text('Meet GM AI'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('How can I help?'), findsOneWidget);
  });

  testWidgets('sending adds only the user message', (tester) async {
    final container =
        await pumpApp(tester, {'locale': 'en', 'onboardingSeen': true});
    await tester.enterText(find.byType(TextField), 'Hello');
    await tester.pump();
    await tester.tap(find.byKey(const Key('send')));
    await tester.pumpAndSettle();

    final messages =
        container.read(chatControllerProvider).active!.messages;
    expect(messages.single.role, MessageRole.user);
    expect(find.textContaining('not connected'), findsOneWidget);
  });

  testWidgets('Persian is right to left and dark theme applies',
      (tester) async {
    final container =
        await pumpApp(tester, {'locale': 'fa', 'onboardingSeen': true});
    container.read(themeModeProvider.notifier).select(ThemeMode.dark);
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(Scaffold));
    expect(Directionality.of(context), TextDirection.rtl);
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  testWidgets('drawer opens settings', (tester) async {
    await pumpApp(tester, {'locale': 'en', 'onboardingSeen': true});
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Theme'), findsOneWidget);
  });

  test('deleting the open chat starts a new one', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final chat = container.read(chatControllerProvider.notifier);
    chat.send('one');
    chat.delete(container.read(chatControllerProvider).activeId!);
    expect(container.read(chatControllerProvider).conversations, isEmpty);
    expect(container.read(chatControllerProvider).active, isNull);
  });

  test('release builds require HTTPS', () {
    expect(AppConfig.isAllowedUrl('http://a.example', release: true), isFalse);
    expect(AppConfig.isAllowedUrl('https://a.example', release: true), isTrue);
  });
}
