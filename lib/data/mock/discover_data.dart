import '../models/discover_models.dart';
import 'demo_data.dart';

final demoDiscoverProfiles = List<DiscoverProfile>.unmodifiable([
  for (final (index, person) in demoProfiles.indexed)
    DiscoverProfile(
      person: person,
      distance: person.city == 'Melbourne' ? 4 + index * 2 : 70 + index * 4,
      match: index < 2 ? 87 : 90 - index,
      suburb: switch (person.id) {
        'person-0' => 'Fitzroy',
        'person-1' => 'Carlton',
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
      matchReason: index < 2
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
