import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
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
      if (!await confirmChatAction(
            context,
            '$action $name?',
            'This conversation will be removed from your inbox.',
            action,
          ) ||
          !context.mounted)
        return;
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
        Icons.notifications_off_outlined,
        () {
          ref
              .read(mutedChatsProvider.notifier)
              .update(
                (ids) => {...ids.where((value) => value != id), if (!muted) id},
              );
        },
      ),
      ('Unmatch', Icons.heart_broken_outlined, () => remove('Unmatch')),
      ('Block', Icons.block, () => remove('Block')),
      (
        'Report',
        Icons.flag_outlined,
        () => context.push('/chats/ch-13?profile=$id'),
      ),
    ];

    return DiscoverPage(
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
                  onTap: action,
                ),
            ],
          ),
        ],
      ),
      footerColor: AppColors.surface,
      footer: AppButton('Unmatch confirm', onPressed: () => remove('Unmatch')),
    );
  }
}
