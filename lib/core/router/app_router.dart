import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock/onboarding_catalog.dart';
import '../../features/onboarding/onboarding_page.dart';
import '../../features/onboarding/splash_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashPage()),
      for (final entry in onboardingScreens.entries)
        GoRoute(
          path: onboardingPath(entry.key),
          builder: (_, state) => OnboardingPage(
            key: state.pageKey,
            id: entry.key,
            screen: entry.value,
          ),
        ),
      GoRoute(
        path: '/onboarding/complete',
        builder: (_, _) => const OnboardingCompletePage(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

String onboardingPath(String destination) =>
    '/onboarding/${destination.toLowerCase()}';
