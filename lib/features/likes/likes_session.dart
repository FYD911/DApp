import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_repository.dart';

enum LikeSort {
  recommended('Recommended'),
  newest('Newest'),
  nearest('Nearest'),
  lastOnline('Last online');

  const LikeSort(this.label);
  final String label;
}

class LikesFilters {
  const LikesFilters({
    this.sort = LikeSort.recommended,
    this.verified = true,
    this.withNote = false,
    this.age = '26 to 34',
    this.distance = 'Within 25 km',
    this.applied = false,
  });

  final LikeSort sort;
  final bool verified;
  final bool withNote;
  final String age;
  final String distance;
  final bool applied;

  LikesFilters change({
    LikeSort? sort,
    bool? verified,
    bool? withNote,
    String? age,
    String? distance,
  }) => LikesFilters(
    sort: sort ?? this.sort,
    verified: verified ?? this.verified,
    withNote: withNote ?? this.withNote,
    age: age ?? this.age,
    distance: distance ?? this.distance,
    applied: true,
  );
}

final likesFiltersProvider = StateProvider<LikesFilters>(
  (ref) => const LikesFilters(),
);
final hiddenLikesProvider = StateProvider<Map<String, String>>(
  (ref) => ref.watch(mockRepositoryProvider).hiddenLikes,
);
final deletedLikesProvider = StateProvider<Set<String>>((ref) => const {});
final withdrawnLikesProvider = StateProvider<Set<String>>((ref) => const {});
final removedMaybeProvider = StateProvider<Set<String>>((ref) => const {});
final restoredConnectionsProvider = StateProvider<Set<String>>(
  (ref) => const {},
);
final hiddenWordsProvider = StateProvider<List<String>>((ref) => const []);
final secretGuessProvider = StateProvider<String?>((ref) => null);
final likeRevealDeadlineProvider = Provider<DateTime>(
  (ref) => DateTime.now().add(const Duration(minutes: 4, seconds: 59)),
);
