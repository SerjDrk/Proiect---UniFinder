import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/app_router.dart';
import 'core/providers.dart';
import 'core/theme/app_theme.dart';
import 'ui/onboarding_page.dart';

void main() {
  runApp(const ProviderScope(child: UniFinderApp()));
}

class UniFinderApp extends ConsumerStatefulWidget {
  const UniFinderApp({super.key});

  @override
  ConsumerState<UniFinderApp> createState() => _UniFinderAppState();
}

class _UniFinderAppState extends ConsumerState<UniFinderApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createRouter();
  }

  Future<void> _resetLocalData() async {
    final db = ref.read(databaseProvider);
    await db.clearUserData();
    ref.invalidate(seedProvider);
    ref.invalidate(consentProvider);
  }

  @override
  Widget build(BuildContext context) {
    final seed = ref.watch(seedProvider);
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'UniFinder MD',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: themeMode,
      routerConfig: _router,
      builder: (context, child) {
        return seed.when(
          data: (_) {
            final consent = ref.watch(consentProvider);
            return consent.when(
              data: (accepted) => accepted
                  ? (child ?? const SizedBox.shrink())
                  : const OnboardingPage(),
              loading: () => const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              ),
              error: (e, st) =>
                  Scaffold(body: Center(child: Text('Eroare: $e'))),
            );
          },
          error: (e, st) => Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Eroare la initializarea datelor'),
                    const SizedBox(height: 8),
                    Text(e.toString()),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _resetLocalData,
                      child: const Text('Reseteaza datele aplicatiei'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
        );
      },
    );
  }
}
