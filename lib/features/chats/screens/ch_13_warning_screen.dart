import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../../likes/likes_session.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch13WarningScreen extends ConsumerWidget {
  const Ch13WarningScreen({this.profileId, super.key});

  final String? profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref
        .watch(mockRepositoryProvider)
        .discoverProfile(profileId)
        .person
        .id;
    return ChatPage(
      title: 'Protective warning',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const ChatHero(
            icon: 'rules-safe',
            title: 'This message may be a scam',
            subtitle: 'It asks for money or moves you to another app.',
          ),
          const DesignPanel(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Text(
              r'"Can you send me $200 for a ticket to see you?"',
              style: TextStyle(fontSize: 15, height: 1.5, letterSpacing: 0),
            ),
          ),
          Column(
            spacing: 8,
            children: [
              DesignRow(
                title: 'Report and block',
                subtitle: '',
                onTap: () async {
                  if (await confirmChatAction(
                        context,
                        'Report and block',
                        'Remove this conversation from your inbox?',
                        'Report and block',
                      ) &&
                      context.mounted) {
                    ref
                        .read(removedChatsProvider.notifier)
                        .update((ids) => {...ids, id});
                    context.go(MainTab.chats.path);
                  }
                },
              ),
              DesignRow(
                title: 'Keep chatting',
                subtitle: '',
                onTap: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    openChatThread(context, id);
                  }
                },
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Hidden words',
        onPressed: () async {
          final value = await editDesignText(
            context,
            title: 'Hidden words',
            initialValue: ref.read(hiddenWordsProvider).join(', '),
          );
          if (value != null && context.mounted) {
            ref.read(hiddenWordsProvider.notifier).state = [
              for (final word in value.split(','))
                if (word.trim().isNotEmpty) word.trim(),
            ];
          }
        },
      ),
    );
  }
}
