import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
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
    return DiscoverPage(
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
                title: 'Chat theme',
                subtitle: theme,
                onTap: () async {
                  final next = await showDialog<String>(
                    context: context,
                    builder: (context) => SimpleDialog(
                      title: const Text('Chat theme'),
                      children: [
                        for (final name in ['Rose', 'Plum'])
                          SimpleDialogOption(
                            onPressed: () => Navigator.pop(context, name),
                            child: Text(name),
                          ),
                      ],
                    ),
                  );
                  if (next != null && context.mounted) {
                    ref
                        .read(chatThemesProvider.notifier)
                        .update((themes) => {...themes, id: next});
                  }
                },
              ),
            ],
          ),
        ],
      ),
      footerColor: AppColors.surface,
      footer: AppButton(
        'Privacy and visibility',
        onPressed: () => showChatNotice(
          context,
          'Privacy and visibility',
          'Read receipts and online visibility are controlled by your chat settings.',
        ),
      ),
    );
  }
}
