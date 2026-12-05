import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../mock/demo_data.dart';
import '../mock/discover_data.dart';

final mockRepositoryProvider = Provider((ref) => MockRepository());

class MockRepository {
  String get otp => '481526';
  String get invite => 'AVA-7K2Q';
  final profiles = demoProfiles;
  final discoverProfiles = demoDiscoverProfiles;
  final featuredSwipeId = demoFeaturedSwipeId;
  final mutualPickIds = demoMutualPickIds;
  final mutualPickReason = demoMutualPickReason;
  final mutualPickDuration = demoMutualPickDuration;
  final coachingWeek = demoCoachingWeek;
  final unreadCount = demoUnreadCount;
  final matches = demoMatches;
  final likes = demoLikes;
  final chats = demoChats;
  final communities = demoCommunities;
  final plans = demoPlans;
  final notifications = demoNotifications;
}

final onboardingProvider =
    StateNotifierProvider<OnboardingSession, Map<String, String>>(
      (ref) => OnboardingSession(),
    );

class OnboardingSession extends StateNotifier<Map<String, String>> {
  OnboardingSession() : super(const {});

  void save(Map<String, String> answers) {
    state = Map.unmodifiable({...state, ...answers});
  }

  void reset() => state = const {};
}
