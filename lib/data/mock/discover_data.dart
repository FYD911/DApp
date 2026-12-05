import '../models/discover_models.dart';
import '../models/demo_models.dart';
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
  for (final (id, name, age, suburb, bio) in [
    (
      'ethan',
      'Ethan',
      29,
      'Collingwood',
      'Weekends are for markets and live music.',
    ),
    (
      'chloe',
      'Chloe',
      27,
      'Brunswick',
      'I am always looking for a new bookshop.',
    ),
  ])
    DiscoverProfile(
      person: DemoProfile(
        id: id,
        name: name,
        age: age,
        city: 'Melbourne',
        photo: 'assets/icons/photo-avatar.svg',
        bio: bio,
        interests: const ['Markets', 'Coffee'],
        prompt: bio,
      ),
      distance: 12,
      match: 82,
      suburb: suburb,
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

const demoSecondLookIds = ['person-6', 'person-7', 'ethan', 'chloe'];
const demoCrossedPaths = [
  ('person-0', 'Crossed paths 3 times near Fitzroy', 'Mon'),
  ('person-5', 'Crossed paths near Southbank', 'Mon'),
  ('ethan', 'Crossed paths near Collingwood', 'Mon'),
];
const demoBoostStats = [
  ('4.2x', 'more views'),
  ('18', 'new likes'),
  ('12m', 'left'),
];
const demoTraits = [
  'Hikes',
  'Big laugh',
  'Close to family',
  'Dog person',
  'Warm',
  'Outdoorsy',
  'Creative',
  'Book lover',
  'Cooking',
  'Travel',
  'Live music',
  'Early bird',
  'Coffee dates',
  'Sporty',
  'Curious',
  'Calm',
  'Funny',
  'Ambitious',
  'Homebody',
  'Adventurous',
];

const demoInterestModes = [
  ('Music', 'See top artists first', 'interest-music'),
  ('Astrology', 'See signs first', 'interest-astrology'),
  ('Food', 'See favourite cuisines first', 'interest-food'),
];
const demoRecentlyPassed = [
  ('person-2', 'Passed 2 hours ago'),
  ('person-4', 'Passed 5 hours ago'),
  ('person-7', 'Passed yesterday'),
];
const demoStandouts = [
  ('person-1', 'My simple pleasures', 'Hot chips at the beach in winter.'),
  ('person-3', 'A perfect weekend', 'A book and time with friends.'),
  ('person-5', 'Something I love', 'Finding new coffee spots.'),
];
const demoPassingThoughts = [
  ('person-0', 'Rain on a tin roof is the best sleep.'),
  ('person-3', "Learning to make my nani's biryani."),
  ('ethan', 'First swim of summer, done.'),
];
const demoIncomingViews = [
  ('person-1', 'Viewed you today', '2h'),
  ('person-4', 'Viewed you yesterday', 'Tue'),
  ('person-6', 'Viewed you twice', 'Mon'),
];
const demoOutgoingViews = [
  ('person-0', 'You viewed this profile today', 'Today'),
  ('person-5', 'You viewed this profile yesterday', 'Tue'),
];
const demoSpotlightIds = ['person-2', 'person-6'];
