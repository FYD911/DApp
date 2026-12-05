import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LocalChatMessage {
  const LocalChatMessage(this.text, {this.image});
  final String text;
  final Uint8List? image;
}

final localMessagesProvider =
    StateProvider<Map<String, List<LocalChatMessage>>>((ref) => const {});
final openToMeetingProvider = StateProvider<Set<String>>((ref) => const {});
final archivedChatsProvider = StateProvider<Set<String>>((ref) => const {});

void openChatThread(BuildContext context, String id) => context.push(
  Uri(path: '/chats/ch-02', queryParameters: {'profile': id}).toString(),
);
