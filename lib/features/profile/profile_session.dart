import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileTextProvider = StateProvider<Map<String, String>>(
  (ref) => const {},
);
final profileVisibilityProvider = StateProvider<Map<String, String>>(
  (ref) => const {},
);
final profileVoiceProvider = StateProvider<bool>((ref) => true);
final profileAutoTopUpProvider = StateProvider<bool>((ref) => false);
final profileCreditsProvider = StateProvider<int>((ref) => 120);
final profileCoachProvider = StateProvider<String>((ref) => 'Sarah');
final profileTrialProvider = StateProvider<bool>((ref) => false);
