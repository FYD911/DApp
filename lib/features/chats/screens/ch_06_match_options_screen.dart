import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch06MatchOptionsScreen extends ConsumerWidget {
  const Ch06MatchOptionsScreen({this.profileId, super.key});

  final String? profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref
        .watch(mockRepositoryProvider)
        .discoverProfile(profileId);
    final name = profile.person.name;
    final id = profile.person.id;
    final muted = ref.watch(mutedChatsProvider).contains(id);

    Future<void> remove(String action) async {
      final result = await openDesignSheet(
        context,
        action == 'Block' ? 7 : 8,
        title: '$action $name?',
      );
      if (!context.mounted || result?.confirmed != true) return;
      if (action == 'Unmatch') {
        final reason = await openDesignSheet(context, 37);
        if (!context.mounted) return;
        if (reason?.confirmed == true) {
          final deletion = await openDesignSheet(context, 53);
          if (!context.mounted || deletion?.confirmed != true) return;
          if (deletion?.choice == 'Delete chat for me') {
            ref
                .read(localMessagesProvider.notifier)
                .update(
                  (messages) => {
                    for (final entry in messages.entries)
                      if (entry.key != id) entry.key: entry.value,
                  },
                );
            ref
                .read(archivedChatsProvider.notifier)
                .update((ids) => {...ids, id});
            context.go(MainTab.chats.path);
            return;
          }
        }
        if (reason?.confirmed == true && reason?.choice != null) {
          ref
              .read(unmatchReasonsProvider.notifier)
              .update((reasons) => {...reasons, id: reason!.choice!});
        }
      }
      ref.read(removedChatsProvider.notifier).update((ids) => {...ids, id});
      context.go(MainTab.chats.path);
    }

    final actions = <(String, IconData, VoidCallback)>[
      (
        'View profile',
        Icons.person_outline,
        () => openDiscoverProfile(context, profile),
      ),
      (
        muted ? 'Unmute' : 'Mute',
        Icons.notifications_none,
        () async {
          if (!muted) {
            final result = await openDesignSheet(
              context,
              9,
              title: 'Mute $name',
            );
            if (!context.mounted || result?.confirmed != true) return;
          }
          ref
              .read(mutedChatsProvider.notifier)
              .update(
                (ids) => {...ids.where((value) => value != id), if (!muted) id},
              );
        },
      ),
      ('Unmatch', Icons.close, () => remove('Unmatch')),
      ('Block', Icons.lock_outline, () => remove('Block')),
      (
        'End kindly',
        Icons.chat_bubble_outline,
        () async {
          final result = await openDesignSheet(context, 58);
          if (!context.mounted || result?.confirmed != true) return;
          ref.read(removedChatsProvider.notifier).update((ids) => {...ids, id});
          context.go(MainTab.chats.path);
        },
      ),
      (
        'Report',
        Icons.flag_outlined,
        () => context.push('/chats/ch-13?profile=$id'),
      ),
    ];

    return ChatPage(
      title: 'Match options',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 12,
            children: [
              ChatInitial(name, size: 56, fontSize: 22),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.nameAndAge,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0,
                      ),
                    ),
                    const DesignCopy('Matched 3 days ago', size: 13),
                  ],
                ),
              ),
            ],
          ),
          Column(
            spacing: 8,
            children: [
              for (final (label, icon, action) in actions)
                DesignRow(
                  title: label,
                  subtitle: '',
                  leading: ChatActionIcon(icon),
                  minHeight: 62,
                  onTap: action,
                ),
            ],
          ),
        ],
      ),
      footer: AppButton('Unmatch confirm', onPressed: () => remove('Unmatch')),
    );
  }
}
