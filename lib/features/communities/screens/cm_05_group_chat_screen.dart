import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/community_data.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../community_widgets.dart';
import '../community_session.dart';

class Cm05GroupChatScreen extends ConsumerWidget {
  const Cm05GroupChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(communityChatProvider);
    return CommunityPage(
      title: 'Group chat',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DesignNotice(
            'recovery-phone',
            '${group.name} · ${group.memberCount} members',
          ),
          Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (message, mine) in communityMessages)
                ChatBubble(text: message, mine: mine),
            ],
          ),
        ],
      ),
      footer: AppButton('Done', onPressed: () => context.go(discoverHome)),
    );
  }
}
