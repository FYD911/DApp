import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch11ExpiredScreen extends ConsumerWidget {
  const Ch11ExpiredScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final extended = ref.watch(extendedMatchProvider);
    Future<void> extend() async {
      if (extended) {
        openChatThread(context, 'person-0');
      } else if (await confirmChatAction(
            context,
            'Extend this match',
            'Reopen the match for another 24 hours?',
            'Extend',
          ) &&
          context.mounted) {
        ref.read(extendedMatchProvider.notifier).state = true;
      }
    }

    return DiscoverPage(
      title: 'Expired match',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ChatHero(
            icon: 'birth-calendar',
            title: extended
                ? 'This match has been extended'
                : 'This match has expired',
            subtitle: extended
                ? 'You have 24 hours to say hi.'
                : 'No one said hi within 7 days.',
          ),
          Column(
            spacing: 8,
            children: [
              DesignRow(
                title: 'Ask Ava to reopen',
                subtitle: 'She decides',
                leading: const ChatActionIcon(Icons.chat_bubble_outline),
                onTap: () async {
                  if (await confirmChatAction(
                        context,
                        'Ask Ava to reopen',
                        'Send a request to Ava?',
                        'Send request',
                      ) &&
                      context.mounted) {
                    showChatNotice(
                      context,
                      'Request sent',
                      'Ava can decide whether to reopen this match.',
                    );
                  }
                },
              ),
              DesignRow(
                title: extended ? 'Open chat' : 'Extend for 24 hours',
                subtitle: extended ? '' : '1 free each day',
                leading: const ChatActionIcon(Icons.schedule),
                onTap: extend,
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        extended ? 'Open chat' : 'Extend this match',
        onPressed: extend,
      ),
    );
  }
}
