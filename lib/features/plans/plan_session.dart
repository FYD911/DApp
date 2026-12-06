import 'package:flutter_riverpod/flutter_riverpod.dart';

final rescheduledSlotProvider = StateProvider<String?>((ref) => null);
final proposedTimeProvider = StateProvider<int>((ref) => 0);
final dateCheckInProvider = StateProvider<String?>((ref) => null);
final eventBookingProvider = StateProvider<bool>((ref) => false);
final postEventConnectionsProvider = StateProvider<Set<String>>(
  (ref) => const {'Liam, 31', 'Omar, 32'},
);
