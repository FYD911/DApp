import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

enum _BrowseOrder { all, nearby, newest }

class Ds03SwipeScreen extends ConsumerStatefulWidget {
  const Ds03SwipeScreen({super.key});

  @override
  ConsumerState<Ds03SwipeScreen> createState() => _Ds03SwipeScreenState();
}

class _Ds03SwipeScreenState extends ConsumerState<Ds03SwipeScreen> {
  _BrowseOrder _order = _BrowseOrder.all;

  @override
  Widget build(BuildContext context) {
    final session = ref.read(discoverProvider.notifier);
    final pool = ref.watch(discoverPoolProvider);
    final repo = ref.watch(mockRepositoryProvider);
    final profile = switch (_order) {
      _BrowseOrder.all =>
        pool
                .where((item) => item.person.id == repo.featuredSwipeId)
                .firstOrNull ??
            pool.firstOrNull,
      _BrowseOrder.nearby => ([
        ...pool,
      ]..sort((a, b) => a.distance.compareTo(b.distance))).firstOrNull,
      _BrowseOrder.newest =>
        repo.discoverProfiles.reversed.where(pool.contains).firstOrNull,
    };

    void movePast(VoidCallback update) {
      update();
      if (ref.read(discoverPoolProvider).isEmpty) {
        context.pushReplacement('/discover/ds-06');
      }
    }

    return DiscoverPage(
      title: 'Browse and swipe',
      trailing: IconButton(
        tooltip: 'How Discover works',
        icon: const Icon(Icons.help_outline, size: 20),
        onPressed: () => openDesignSheet(context, 31),
      ),
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (profile != null)
            ProfileSwipeCard(
              profile: profile,
              height: 560,
              swipeEnabled: true,
              lowerDetails: true,
              onPass: () async {
                final result = await openDesignSheet(context, 4);
                if (!mounted || result?.confirmed != true) return;
                if (result!.choice == "Don't recommend again") {
                  movePast(() => session.hide(profile.person.id));
                } else {
                  session.pass(profile.person.id);
                  final undo = await openDesignSheet(context, 49);
                  if (!mounted) return;
                  if (undo?.confirmed == true) {
                    session.rewind(profile.person.id);
                  } else if (ref.read(discoverPoolProvider).isEmpty) {
                    context.pushReplacement('/discover/ds-06');
                  }
                }
              },
              onLike: () async {
                final result = await openDesignSheet(context, 2);
                if (!mounted || result?.confirmed != true) return;
                movePast(
                  () => session.likeWithNote(
                    profile.person.id,
                    result!.note.trim(),
                  ),
                );
                showDiscoverMessage(context, 'Liked ${profile.person.name}');
              },
            )
          else
            AppButton(
              "You've seen everyone for now",
              onPressed: () => context.pushReplacement('/discover/ds-06'),
            ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final order in _BrowseOrder.values)
                DesignPill(
                  switch (order) {
                    _BrowseOrder.all => 'All',
                    _BrowseOrder.nearby => 'Nearby',
                    _BrowseOrder.newest => 'Newest',
                  },
                  selected: _order == order,
                  onPressed: () => setState(() => _order = order),
                ),
            ],
          ),
        ],
      ),
      footer: profile == null
          ? null
          : AppButton(
              "Hide or don't recommend",
              onPressed: () async {
                final result = await openDesignSheet(context, 4);
                if (mounted && result?.confirmed == true) {
                  movePast(
                    () => result!.choice == 'Hide for now'
                        ? session.pass(profile.person.id)
                        : session.hide(profile.person.id),
                  );
                }
              },
            ),
    );
  }
}
