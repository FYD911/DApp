import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/contacts_data.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch17UnmatchedScreen extends ConsumerWidget {
  const Ch17UnmatchedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final unmatched = {
      ...demoUnmatchedChats,
      for (final id in ref.watch(removedChatsProvider))
        if (!demoUnmatchedChats.containsKey(id)) id: 'Unmatched today',
    };
    return ChatPage(
      title: 'Unmatched',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Unmatched'),
          const DesignCopy(
            'People you unmatched or who unmatched you in the last 30 days.',
          ),
          Column(
            spacing: 8,
            children: [
              for (final entry in unmatched.entries)
                DesignRow(
                  title: repo.discoverProfile(entry.key).nameAndAge,
                  subtitle: entry.value,
                  leading: ChatInitial(
                    repo.discoverProfile(entry.key).person.name,
                  ),
                  trailing: const DesignCopy('Report', size: 13),
                  minHeight: 66,
                  onTap: () =>
                      context.push('/chats/ch-13?profile=${entry.key}'),
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Done',
        onPressed: () => context.go(MainTab.chats.path),
      ),
    );
  }
}
