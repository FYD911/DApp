import '../../sheets/sheet_navigation.dart';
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
      trailing: IconButton(
        tooltip: 'First-run intro video',
        icon: const Icon(Icons.play_circle_outline),
        onPressed: () async {
          final result = await openDesignSheet(context, 54);
          if (context.mounted && result?.confirmed == true) {
            await openDesignSheet(context, 31);
          }
        },
      ),
      topLevel: true,
      headerTopPadding: 14,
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
                  onPressed: () async {
                    final result = await openDesignSheet(
                      context,
                      1,
                      choice: option == 'Marriage'
                          ? 'Serious & Marriage'
                          : option,
                    );
                    if (!context.mounted) return;
                    if (result?.action == 1) {
                      context.push('/settings/st-03');
                    } else if (result?.confirmed == true &&
                        result?.choice != null) {
                      final choice = result!.choice!;
                      if (choice == 'Communities') {
                        context.push('/communities/cm-01');
                      } else {
                        session.setZone(
                          choice == 'Serious & Marriage' ? 'Marriage' : choice,
                        );
                      }
                    }
                  },
                ),
            ],
          ),
          DesignRow(
            title: 'Today',
            leading: const DesignIcon('discover-today', 22),
            subtitle:
                '${repo.likes.length} new likes · ${repo.unreadCount} unread · Week ${repo.coachingWeek} of coaching',
            onTap: () => context.push('/discover/ds-22'),
            trailing: IconButton(
              tooltip: 'In-app notification',
              icon: const Icon(Icons.notifications_none_rounded),
              onPressed: () async {
                final result = await openDesignSheet(context, 47);
                if (context.mounted && result?.confirmed == true) {
                  context.push('/chats/ch-02');
                }
              },
            ),
          ),
          if (profile != null)
            ProfileSwipeCard(
              profile: profile,
              height: 440,
              onPass: () async {
                final result = await openDesignSheet(context, 4);
                if (!context.mounted || result?.confirmed != true) return;
                if (result!.choice == "Don't recommend again") {
                  session.hide(profile.person.id);
                } else {
                  session.pass(profile.person.id);
                }
              },
              onLike: () async {
                final result = await openDesignSheet(context, 2);
                if (!context.mounted || result?.confirmed != true) return;
                session.likeWithNote(profile.person.id, result!.note.trim());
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
                onPressed: () => context.push('/discover/ds-23'),
              ),
              DesignPill(
                'Spaces',
                onPressed: () => context.push('/discover/ds-11'),
              ),
              DesignPill(
                'AI search',
                onPressed: () => context.push('/discover/ds-26'),
              ),
              DesignPill(
                'Filters',
                onPressed: () => context.push('/discover/ds-05'),
              ),
              DesignPill(
                'Instant Match',
                onPressed: () => context.push('/discover/ds-29'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
