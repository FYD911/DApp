import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds01DiscoverScreen extends ConsumerWidget {
  const Ds01DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final zone = ref.watch(discoverProvider).zone;
    final session = ref.read(discoverProvider.notifier);
    final pool = ref.watch(discoverPoolProvider);
    final profile = pool.firstOrNull;
    return DiscoverPage(
      title: 'Discover',
      topLevel: true,
      headerTopPadding: 14,
      leading: const Padding(
        padding: EdgeInsets.all(9),
        child: DesignIcon('discover-brand', 26),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 8,
            children: [
              for (final option in [
                'Dating',
                'Marriage',
                'Friendship',
                'Communities',
              ])
                DesignPill(
                  option,
                  selected: zone == option,
                  onPressed: option == 'Communities'
                      ? () => context.go(MainTab.communities.path)
                      : () => session.setZone(option),
                ),
            ],
          ),
          DesignRow(
            title: 'Today',
            leading: const DesignIcon('discover-today', 22),
            subtitle:
                '${repo.likes.length} new likes · ${repo.unreadCount} unread · Week ${repo.coachingWeek} of coaching',
            onTap: () => showModalBottomSheet<void>(
              context: context,
              showDragHandle: true,
              builder: (context) => SafeArea(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
                  children: [
                    for (final notice in repo.notifications)
                      ListTile(
                        title: Text(notice.title),
                        subtitle: Text(notice.body),
                      ),
                  ],
                ),
              ),
            ),
          ),
          if (profile != null)
            ProfileSwipeCard(
              profile: profile,
              height: 440,
              onPass: () => session.pass(profile.person.id),
              onLike: () {
                session.like(profile.person.id);
                showDiscoverMessage(context, 'Liked ${profile.person.name}');
              },
            )
          else
            AppButton(
              "You've seen everyone for now",
              onPressed: () => context.push('/discover/ds-06'),
            ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DesignPill(
                'Mutual Pick',
                onPressed: () => context.push('/discover/ds-02'),
              ),
              DesignPill(
                'Standouts',
                onPressed: () {
                  final standouts = [...pool]
                    ..sort((a, b) => b.match.compareTo(a.match));
                  final top = standouts.firstOrNull;
                  if (top == null) {
                    context.push('/discover/ds-06');
                  } else {
                    openDiscoverProfile(context, top);
                  }
                },
              ),
              DesignPill(
                'Spaces',
                onPressed: () => context.go(MainTab.communities.path),
              ),
              DesignPill(
                'AI search',
                onPressed: () => context.push('/discover/ds-05?search=1'),
              ),
              DesignPill(
                'Filters',
                onPressed: () => context.push('/discover/ds-05'),
              ),
              DesignPill(
                'Instant Match',
                onPressed: () => context.push('/discover/ds-02'),
              ),
              DesignPill(
                'Swipe',
                onPressed: () => context.push('/discover/ds-03'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
