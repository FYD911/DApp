import 'package:flutter_riverpod/flutter_riverpod.dart';

final settingsToggleProvider = StateProvider<Map<String, bool>>(
  (ref) => const {},
);
final settingsChoiceProvider = StateProvider<Map<String, String>>(
  (ref) => const {},
);
final settingsBlockListProvider = StateProvider<Set<String>>((ref) => const {});
final settingsZonesProvider = StateProvider<Map<String, String>>(
  (ref) => const {
    'Dating': 'Active',
    'Serious & Marriage': 'Active',
    'Friendship': 'Not joined',
    'Communities': 'Not joined',
  },
);
final settingsSubscriptionCancelledProvider = StateProvider<bool>(
  (ref) => false,
);
final settingsSnoozedProvider = StateProvider<bool>((ref) => false);
final settingsDeletionProvider = StateProvider<bool>((ref) => false);
