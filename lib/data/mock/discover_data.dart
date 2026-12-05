import '../models/discover_models.dart';
import 'demo_data.dart';

final demoDiscoverProfiles = List<DiscoverProfile>.unmodifiable([
  for (final (index, person) in demoProfiles.indexed)
    DiscoverProfile(
      person: person,
      distance: person.city == 'Melbourne' ? 4 + index * 2 : 70 + index * 4,
      match: index < 2 || index == 5 ? 87 : 90 - index,
      suburb: switch (person.id) {
        'person-0' => 'Fitzroy',
        'person-1' => 'Carlton',
        'person-2' => 'Richmond',
        'person-5' => 'Southbank',
        _ => null,
      },
      intent: index % 5 == 3
          ? 'Marriage'
          : (index % 5 == 4 ? 'Friendship' : 'Long-term'),
      religion: index % 5 == 3
          ? 'Muslim'
          : (index % 2 == 0 ? 'Christian' : 'Prefer not to say'),
      signals: index.isEven,
      sunday: person.id == 'person-0'
          ? 'Market, long walk, friends round for dinner.'
          : null,
      matchReason: index < 2 || index == 5
          ? 'You both value family and weekend hikes.'
          : null,
      tags: person.id == 'person-0'
          ? const ['Non-smoker', 'Hiking', 'Cooking']
          : person.interests,
    ),
]);

const demoFeaturedSwipeId = 'person-1';
const demoMutualPickIds = ['person-2', 'person-3'];
const demoMutualPickReason = 'Both of you value honesty and travel.';
const demoMutualPickDuration = Duration(hours: 17, minutes: 42, seconds: 5);
const demoCoachingWeek = 2;
const demoUnreadCount = 2;

const demoSlowModeIds = ['person-3', 'person-4', 'person-5'];
const demoDoubleDatePartnerId = 'person-5';
const demoDoubleDatePairIds = ['person-4', 'person-6'];
const demoDoubleDateActivities = ['Trivia night', 'Bowling', 'Brunch'];
const demoRoseNote = 'Your travel photos made me want to plan a trip.';
const demoCompatibilityScores = [
  ('Family and future', 96),
  ('Communication', 88),
  ('Lifestyle', 84),
  ('Faith and culture', 72),
  ('Social energy', 64),
];

const demoDiscoverSpaces = [
  DiscoverSpace('free-tonight', 'Free tonight', '412', 'space-tonight', [
    'person-3',
    'person-5',
  ], zone: 'Dating'),
  DiscoverSpace('coffee-date', 'Coffee date', '1.2k', 'space-coffee', [
    'person-5',
    'person-0',
    'person-1',
  ], zone: 'Dating'),
  DiscoverSpace('verified', 'Verified only', '3.4k', 'space-verified', [
    'person-0',
    'person-4',
    'person-6',
  ]),
  DiscoverSpace('book-lovers', 'Book lovers', '680', 'space-books', [
    'person-3',
    'person-8',
  ], zone: 'Friendship'),
];
