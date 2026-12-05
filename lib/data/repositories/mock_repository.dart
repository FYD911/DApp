import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../mock/demo_data.dart';
import '../mock/contacts_data.dart';
import '../mock/discover_data.dart';
import '../models/discover_models.dart';

final mockRepositoryProvider = Provider((ref) => MockRepository());

class MockRepository {
  String get otp => '481526';
  String get invite => 'AVA-7K2Q';
  final incomingLikes = demoIncomingLikes;
  final likeNote = demoLikeNote;
  final sentLikes = demoSentLikes;
  final connections = demoConnections;
  final closedConnections = demoClosedConnections;
  final maybeLikes = demoMaybeLikes;
  final hiddenLikes = demoHiddenLikes;
  final likeReveal = demoLikeReveal;
  final secretAdmirers = demoSecretAdmirers;
  final newMatches = demoNewMatches;
  final inbox = demoInbox;
  final contactMessages = demoContactMessages;
  final profiles = demoProfiles;
  final spaces = demoDiscoverSpaces;
  final interestModes = demoInterestModes;
  final recentlyPassed = demoRecentlyPassed;
  final standouts = demoStandouts;
  final passingThoughts = demoPassingThoughts;
  final incomingViews = demoIncomingViews;
  final outgoingViews = demoOutgoingViews;
  final spotlightIds = demoSpotlightIds;
  final secondLookIds = demoSecondLookIds;
  final crossedPaths = demoCrossedPaths;
  final boostStats = demoBoostStats;
  final traits = demoTraits;
  final slowModeIds = demoSlowModeIds;
  final doubleDatePartnerId = demoDoubleDatePartnerId;
  final doubleDatePairIds = demoDoubleDatePairIds;
  final doubleDateActivities = demoDoubleDateActivities;
  final roseNote = demoRoseNote;
  final compatibilityScores = demoCompatibilityScores;

  DiscoverProfile discoverProfile(String? id, {String fallback = 'person-0'}) =>
      discoverProfiles
          .where((profile) => profile.person.id == id)
          .firstOrNull ??
      discoverProfiles.firstWhere((profile) => profile.person.id == fallback);

  DiscoverSpace discoverSpace(String? id) =>
      spaces.where((space) => space.id == id).firstOrNull ?? spaces[1];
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
