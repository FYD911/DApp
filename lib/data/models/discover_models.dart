import 'demo_models.dart';

class DiscoverProfile {
  const DiscoverProfile({
    required this.person,
    required this.distance,
    required this.match,
    this.suburb,
    this.intent = 'Long-term',
    this.religion = 'Prefer not to say',
    this.signals = false,
    this.sunday,
    this.matchReason,
    this.tags = const [],
  });

  final DemoProfile person;
  final int distance;
  final int match;
  final String? suburb;
  final String intent;
  final String religion;
  final bool signals;
  final String? sunday;
  final String? matchReason;
  final List<String> tags;

  String get location =>
      suburb == null ? person.city : '$suburb, ${person.city}';
  String get nameAndAge => '${person.name}, ${person.age}';
}

class DiscoverSpace {
  const DiscoverSpace(
    this.id,
    this.title,
    this.memberCount,
    this.icon,
    this.profileIds, {
    this.zone,
  });

  final String id;
  final String title;
  final String memberCount;
  final String icon;
  final List<String> profileIds;
  final String? zone;

  String get description =>
      zone == null ? '$memberCount people' : '$memberCount people · $zone';
}
