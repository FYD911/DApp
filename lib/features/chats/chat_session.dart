import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock/contacts_data.dart';

class LocalChatMessage {
  const LocalChatMessage(this.text, {this.image, this.viewOnce = false});
  final String text;
  final Uint8List? image;
  final bool viewOnce;
}

final localMessagesProvider =
    StateProvider<Map<String, List<LocalChatMessage>>>((ref) => const {});
final openToMeetingProvider = StateProvider<Set<String>>((ref) => const {});
final archivedChatsProvider = StateProvider<Set<String>>((ref) => const {});
final demoArchivedThreadsProvider = StateProvider<Set<String>>(
  (ref) => demoArchivedChats.keys.toSet(),
);
final snoozedChatsProvider = StateProvider<Map<String, String>>(
  (ref) => const {},
);
final mutedChatsProvider = StateProvider<Set<String>>((ref) => const {});
final unmatchReasonsProvider = StateProvider<Map<String, String>>(
  (ref) => const {},
);
final removedChatsProvider = StateProvider<Set<String>>((ref) => const {});
final chatPreferencesProvider = StateProvider<Map<String, Map<String, bool>>>(
  (ref) => const {},
);
final chatThemesProvider = StateProvider<Map<String, String>>(
  (ref) => const {},
);
final extendedMatchProvider = StateProvider<bool>((ref) => false);

class ChatPhotoOptions {
  const ChatPhotoOptions(this.caption, this.viewOnce, {this.remove = false});
  final String caption;
  final bool viewOnce;
  final bool remove;
}

void openChatThread(BuildContext context, String id) => context.push(
  Uri(path: '/chats/ch-02', queryParameters: {'profile': id}).toString(),
);
