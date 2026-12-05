import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_widgets.dart';

class Ds22TodayScreen extends ConsumerWidget {
  const Ds22TodayScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    return DiscoverPage(
      title: 'Today summary panel',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Today'),
          const DesignProgress(
            'Profile',
            '7 of 10 done',
            .7,
            labelHeight: 1.25,
          ),
          Column(
            spacing: 8,
            children: [
              DesignRow(
                icon: 'likes-empty',
                minHeight: 62,
                title: '${repo.likes.length} new likes',
                subtitle: '',
                onTap: () => context.go(MainTab.likes.path),
              ),
              DesignRow(
                icon: 'space-coffee',
                minHeight: 62,
                title: '${repo.unreadCount} unread messages',
                subtitle: '',
                onTap: () => context.go(MainTab.chats.path),
              ),
              DesignRow(
                icon: 'space-books',
                minHeight: 64,
                title: 'Coaching week ${repo.coachingWeek}',
                subtitle: 'Connect Better',
                onTap: () => context.go(MainTab.coaching.path),
              ),
              DesignRow(
                icon: 'discover-today',
                minHeight: 64,
                title: 'Insight',
                subtitle: 'Your photos with friends get 2x likes',
                onTap: () => context.go(MainTab.profile.path),
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Profile view',
        onPressed: () =>
            openDiscoverProfile(context, repo.discoverProfile(null)),
      ),
    );
  }
}
