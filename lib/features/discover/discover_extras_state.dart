import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final interestModeProvider = StateProvider<String?>((ref) => null);
final maybeListProvider = StateProvider<Set<String>>((ref) => const {});
final rewoundFixtureProvider = StateProvider<Set<String>>((ref) => const {});
final hideViewsProvider = StateProvider<bool>((ref) => false);
final hideAiSearchProvider = StateProvider<bool>((ref) => false);
final passingThoughtProvider = StateProvider<PassingThought?>((ref) => null);
final instantMatchProvider = StateProvider<InstantMatch?>((ref) => null);

class PassingThought {
  PassingThought(this.text, this.image, this.sharedAt);
  final String text;
  final Uint8List? image;
  final DateTime sharedAt;

  bool get isCurrent =>
      DateTime.now().difference(sharedAt) < const Duration(days: 7);
}

class InstantMatch {
  const InstantMatch(this.zone, this.confirmedAt);
  final String zone;
  final DateTime confirmedAt;

  bool get canUndo =>
      DateTime.now().difference(confirmedAt) < const Duration(minutes: 10);
}
