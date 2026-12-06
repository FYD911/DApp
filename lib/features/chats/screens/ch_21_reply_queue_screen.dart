import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/contacts_data.dart';
import '../../../data/repositories/mock_repository.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch21ReplyQueueScreen extends ConsumerWidget {
  const Ch21ReplyQueueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final removed = ref.watch(removedChatsProvider);
    final messages = ref.watch(localMessagesProvider);
    final entries = demoReplyQueue
        .where(
          (row) => !removed.contains(row.$1) && !messages.containsKey(row.$1),
        )
        .toList();
    return ChatPage(
      title: 'Reply queue',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DesignPanel(
            strong: true,
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Reply queue: ${4 + entries.length} of 8',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
                DesignProgress(
                  '',
                  'Signals 0.8 raises your limit to 10',
                  (4 + entries.length) / 8,
                  labelHeight: 1.2,
                ),
              ],
            ),
          ),
          Column(
            spacing: 8,
            children: [
              for (final (id, detail, action) in entries)
                DesignRow(
                  title: repo.discoverProfile(id).nameAndAge,
                  subtitle: detail,
                  minHeight: 66,
                  leading: ChatInitial(repo.discoverProfile(id).person.name),
                  trailing: DesignCopy(action, size: 13),
                  onTap: () async {
                    if (action == 'Reply') {
                      openChatThread(context, id);
                      return;
                    }
                    final lane = await openDesignSheet(context, 57);
                    if (!context.mounted || lane?.confirmed != true) return;
                    if (lane?.choice == 'End kindly') {
                      final result = await openDesignSheet(context, 58);
                      if (!context.mounted || result?.confirmed != true) return;
                      ref
                          .read(removedChatsProvider.notifier)
                          .update((ids) => {...ids, id});
                    } else if (lane?.choice == 'Ask her out') {
                      context.push('/plans/pl-02');
                    }
                  },
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Unmatched',
        onPressed: () => context.push('/chats/ch-17'),
      ),
    );
  }
}
