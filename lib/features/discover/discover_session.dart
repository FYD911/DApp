import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/discover_models.dart';
import '../../data/repositories/mock_repository.dart';

enum DiscoverFilter {
  age('Age', ['26 to 34', '18 to 40', '35 to 55']),
  distance('Distance', ['Within 25 km', 'Within 40 km', 'Within 100 km']),
  intent('Intent', ['Long-term', 'Marriage', 'Friendship', 'Any']),
  religion('Religion', ['Any', 'Christian', 'Muslim', 'Prefer not to say']);

  const DiscoverFilter(this.label, this.options);
  final String label;
  final List<String> options;
}

final discoverProvider = NotifierProvider<DiscoverSession, DiscoverState>(
  DiscoverSession.new,
);

class DiscoverState {
  const DiscoverState({
    this.zone = 'Dating',
    this.filters = const {},
    this.strict = const {DiscoverFilter.age, DiscoverFilter.intent},
    this.signalsOnly = false,
    this.prioritiseNearby = true,
    this.passed = const {},
    this.liked = const {},
    this.hidden = const {},
    this.notes = const {},
    this.joinedSpaces = const {},
    this.roseRecipient,
    this.slowMode = true,
    this.lastFeedReset,
  });

  final String zone;
  final Map<DiscoverFilter, String> filters;
  final Set<DiscoverFilter> strict;
  final bool signalsOnly;
  final bool prioritiseNearby;
  final Set<String> passed;
  final Set<String> liked;
  final Set<String> hidden;
  final Map<String, String> notes;
  final Set<String> joinedSpaces;
  final String? roseRecipient;
  final bool slowMode;
  final DateTime? lastFeedReset;

  String value(DiscoverFilter filter) =>
      filters[filter] ?? filter.options.first;

  int get distance => int.parse(value(DiscoverFilter.distance).split(' ')[1]);

  DiscoverState copyWith({
    String? zone,
    Map<DiscoverFilter, String>? filters,
    Set<DiscoverFilter>? strict,
    bool? signalsOnly,
    bool? prioritiseNearby,
    Set<String>? passed,
    Set<String>? liked,
    Set<String>? hidden,
    Map<String, String>? notes,
    Set<String>? joinedSpaces,
    String? roseRecipient,
    bool? slowMode,
    DateTime? lastFeedReset,
  }) => DiscoverState(
    zone: zone ?? this.zone,
    filters: filters ?? this.filters,
    strict: strict ?? this.strict,
    signalsOnly: signalsOnly ?? this.signalsOnly,
    prioritiseNearby: prioritiseNearby ?? this.prioritiseNearby,
    passed: passed ?? this.passed,
    liked: liked ?? this.liked,
    hidden: hidden ?? this.hidden,
    notes: notes ?? this.notes,
    joinedSpaces: joinedSpaces ?? this.joinedSpaces,
    roseRecipient: roseRecipient ?? this.roseRecipient,
    slowMode: slowMode ?? this.slowMode,
    lastFeedReset: lastFeedReset ?? this.lastFeedReset,
  );
}

class DiscoverSession extends Notifier<DiscoverState> {
  @override
  DiscoverState build() => const DiscoverState();

  void setZone(String zone) => state = state.copyWith(zone: zone);

  void setFilter(DiscoverFilter filter, String value, bool strict) {
    state = state.copyWith(
      filters: Map.unmodifiable({...state.filters, filter: value}),
      strict: Set.unmodifiable({
        ...state.strict.where((item) => item != filter),
        if (strict) filter,
      }),
    );
  }

  void setSignals(bool value) => state = state.copyWith(signalsOnly: value);
  void setNearby(bool value) => state = state.copyWith(prioritiseNearby: value);
  void pass(String id) =>
      state = state.copyWith(passed: Set.unmodifiable({...state.passed, id}));
  void rewind(String id) => state = state.copyWith(
    passed: Set.unmodifiable(state.passed.where((item) => item != id)),
  );
  void like(String id) =>
      state = state.copyWith(liked: Set.unmodifiable({...state.liked, id}));
  void hide(String id) =>
      state = state.copyWith(hidden: Set.unmodifiable({...state.hidden, id}));
  void likeWithNote(String id, String note) => state = state.copyWith(
    liked: Set.unmodifiable({...state.liked, id}),
    notes: Map.unmodifiable({...state.notes, id: note}),
  );

  bool sendRose(String id, String note) {
    if (state.roseRecipient != null) return false;
    state = state.copyWith(
      roseRecipient: id,
      liked: Set.unmodifiable({...state.liked, id}),
      notes: Map.unmodifiable({...state.notes, id: note}),
    );
    return true;
  }

  void setSlowMode(bool enabled) => state = state.copyWith(slowMode: enabled);

  void toggleSpace(String id) => state = state.copyWith(
    joinedSpaces: Set.unmodifiable({
      ...state.joinedSpaces.where((item) => item != id),
      if (!state.joinedSpaces.contains(id)) id,
    }),
  );

  bool resetFeed(DateTime now) {
    final lastReset = state.lastFeedReset;
    if (lastReset != null &&
        now.isBefore(lastReset.add(const Duration(days: 30))))
      return false;
    state = state.copyWith(passed: const {}, lastFeedReset: now);
    return true;
  }
}

final discoverPoolProvider = Provider<List<DiscoverProfile>>((ref) {
  final state = ref.watch(discoverProvider);
  final profiles = ref.watch(mockRepositoryProvider).discoverProfiles;
  final ages = state
      .value(DiscoverFilter.age)
      .split(' to ')
      .map(int.parse)
      .toList();
  final intent = switch (state.zone) {
    'Marriage' || 'Friendship' => state.zone,
    _ => state.value(DiscoverFilter.intent),
  };
  final religion = state.value(DiscoverFilter.religion);
  final distanceLimit =
      state.distance +
      (state.strict.contains(DiscoverFilter.distance) ? 0 : 15);

  final pool = profiles.where((profile) {
    final id = profile.person.id;
    final age = profile.person.age;
    return !state.passed.contains(id) &&
        !state.liked.contains(id) &&
        !state.hidden.contains(id) &&
        (!state.signalsOnly || profile.signals) &&
        (!state.strict.contains(DiscoverFilter.age) ||
            (age >= ages.first && age <= ages.last)) &&
        profile.distance <= distanceLimit &&
        (!(state.zone != 'Dating' ||
                state.strict.contains(DiscoverFilter.intent)) ||
            intent == 'Any' ||
            profile.intent == intent) &&
        (!state.strict.contains(DiscoverFilter.religion) ||
            religion == 'Any' ||
            profile.religion == religion);
  }).toList();
  if (state.prioritiseNearby) {
    pool.sort((a, b) => a.distance.compareTo(b.distance));
  }
  return List.unmodifiable(pool);
});
