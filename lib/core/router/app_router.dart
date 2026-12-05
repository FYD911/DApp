import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock/onboarding_catalog.dart';
import '../../features/onboarding/onboarding_page.dart';
import '../../features/onboarding/screens/on_01_welcome_screen.dart';
import '../../features/onboarding/screens/on_02_waitlist_screen.dart';
import '../../features/onboarding/screens/on_03_invite_screen.dart';
import '../../features/onboarding/screens/on_04_signup_screen.dart';
import '../../features/onboarding/screens/on_05_otp_screen.dart';
import '../../features/onboarding/screens/on_06_login_screen.dart';
import '../../features/onboarding/screens/on_07_age_check_screen.dart';
import '../../features/onboarding/screens/on_08_selfie_screen.dart';
import '../../features/onboarding/screens/on_09_zones_screen.dart';
import '../../features/onboarding/screens/on_10_voice_interview_screen.dart';
import '../../features/onboarding/screens/on_11_draft_review_screen.dart';
import '../../features/onboarding/screens/on_12_photos_screen.dart';
import '../../features/onboarding/splash_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashPage()),
      for (final entry in onboardingScreens.entries)
        GoRoute(
          path: onboardingPath(entry.key),
          builder: (_, state) => switch (entry.key) {
            'ON-01' => const On01WelcomeScreen(),
            'ON-02' => const On02WaitlistScreen(),
            'ON-03' => const On03InviteScreen(),
            'ON-04' => const On04SignupScreen(),
            'ON-05' => const On05OtpScreen(),
            'ON-06' => const On06LoginScreen(),
            'ON-07' => const On07AgeCheckScreen(),
            'ON-08' => const On08SelfieScreen(),
            'ON-09' => const On09ZonesScreen(),
            'ON-10' => const On10VoiceInterviewScreen(),
            'ON-11' => const On11DraftReviewScreen(),
            'ON-12' => const On12PhotosScreen(),
            _ => OnboardingPage(
              key: state.pageKey,
              id: entry.key,
              screen: entry.value,
            ),
          },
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
