import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch10SettingsScreen extends ConsumerWidget {
  const Ch10SettingsScreen({this.profileId, super.key});

  final String? profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref
        .watch(mockRepositoryProvider)
        .discoverProfile(profileId)
        .person
        .id;
    final preferences = ref.watch(chatPreferencesProvider)[id] ?? const {};
    final muted = ref.watch(mutedChatsProvider).contains(id);
    final theme = ref.watch(chatThemesProvider)[id] ?? 'Rose';
    return ChatPage(
      title: 'Conversation settings',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Chat settings'),
          Column(
            spacing: 8,
            children: [
              ChatToggle(
                'Mute this chat',
                value: muted,
                onChanged: (value) {
                  ref
                      .read(mutedChatsProvider.notifier)
                      .update(
                        (ids) => {
                          ...ids.where((entry) => entry != id),
                          if (value) id,
                        },
                      );
                },
              ),
              for (final (label, defaultValue) in const [
                ('Read receipts', false),
                ('Show when I am online', false),
                ('Notify me only for this match', true),
              ])
                ChatToggle(
                  label,
                  value: preferences[label] ?? defaultValue,
                  onChanged: (value) {
                    ref
                        .read(chatPreferencesProvider.notifier)
                        .update(
                          (settings) => {
                            ...settings,
                            id: {...?settings[id], label: value},
                          },
                        );
                  },
                ),
              DesignRow(
                title: 'Snooze chat notifications',
                subtitle: ref.watch(snoozedChatsProvider)[id] ?? '',
                onTap: () async {
                  final result = await openDesignSheet(context, 35);
                  if (!context.mounted || result?.confirmed != true) return;
                  ref
                      .read(snoozedChatsProvider.notifier)
                      .update(
                        (entries) => {
                          ...entries,
                          id: result?.choice ?? '1 hour',
                        },
                      );
                  final nudge = await openDesignSheet(context, 36);
                  if (context.mounted && nudge?.confirmed == true) {
                    ref
                        .read(localMessagesProvider.notifier)
                        .update(
                          (messages) => {
                            ...messages,
                            id: [
                              ...?messages[id],
                              const LocalChatMessage(
                                'What are you up to this weekend?',
                              ),
                            ],
                          },
                        );
                    openChatThread(context, id);
                  }
                },
              ),
              DesignRow(
                title: 'Chat theme',
                subtitle: theme,
                onTap: () => context.push('/chats/ch-19?profile=$id'),
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Privacy and visibility',
        onPressed: () => context.push('/settings/st-02'),
      ),
    );
  }
}
