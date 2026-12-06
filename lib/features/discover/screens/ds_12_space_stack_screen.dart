import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds12SpaceStackScreen extends ConsumerWidget {
  const Ds12SpaceStackScreen({this.spaceId, super.key});
  final String? spaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final space = repo.discoverSpace(spaceId);
    final state = ref.watch(discoverProvider);
    final session = ref.read(discoverProvider.notifier);
    final joined = state.joinedSpaces.contains(space.id);
    final profile = space.profileIds
        .where(
          (id) =>
              !state.passed.contains(id) &&
              !state.liked.contains(id) &&
              !state.hidden.contains(id),
        )
        .map(repo.discoverProfile)
        .firstOrNull;

    return DiscoverPage(
      title: 'Space card stack',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          DesignNotice(
            'space-stack',
            '${space.title} space · ${space.memberCount} people',
          ),
          if (profile != null)
            ProfileSwipeCard(
              profile: profile,
              height: 470,
              swipeEnabled: true,
              lowerDetails: true,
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
            DesignRow(
              title: "You've seen everyone in this space",
              subtitle: '',
              onTap: () => context.push('/discover/ds-06'),
            ),
        ],
      ),
      footer: AppButton(
        'Join or leave a space',
        onPressed: () async {
          final change = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(
                joined ? 'Leave ${space.title}?' : 'Join ${space.title}?',
              ),
              content: Text(space.description),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(joined ? 'Leave space' : 'Join space'),
                ),
              ],
            ),
          );
          if (!context.mounted || change != true) return;
          session.toggleSpace(space.id);
          showDiscoverMessage(
            context,
            joined ? 'Left ${space.title}' : 'Joined ${space.title}',
          );
        },
      ),
    );
  }
}
