import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/storage/preferences.dart';
import '../../core/widgets/brand_mark.dart';
import '../../l10n/app_localizations.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void initState() {
    super.initState();
    _controller.forward().whenComplete(() {
      if (!mounted) return;
      final seen =
          ref.read(preferencesProvider).getBool('onboardingSeen') ?? false;
      context.go(seen ? '/' : '/onboarding');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final curved =
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: curved,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RotationTransition(
                turns: Tween<double>(begin: -0.125, end: 0).animate(curved),
                child: const BrandMark(size: 112),
              ),
              const SizedBox(height: 24),
              Text(l10n.appName, style: text.headlineMedium),
              const SizedBox(height: 8),
              Text(l10n.tagline, style: text.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
