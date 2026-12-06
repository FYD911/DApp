import 'package:flutter_riverpod/flutter_riverpod.dart';

final communityChatProvider = StateProvider<CommunityChat>(
  (ref) => const CommunityChat('Sunday hikers', 6),
);

class CommunityChat {
  const CommunityChat(this.name, this.memberCount);

  final String name;
  final int memberCount;
}
