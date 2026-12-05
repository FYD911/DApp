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
              onPass: () => movePast(() => session.pass(profile.person.id)),
              onLike: () {
                showDiscoverMessage(context, 'Liked ${profile.person.name}');
                movePast(() => session.like(profile.person.id));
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
                final hide = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Hide ${profile.person.name}?'),
                    content: const Text(
                      'This profile will be removed from your suggestions.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Hide profile'),
                      ),
                    ],
                  ),
                );
                if (mounted && hide == true)
                  movePast(() => session.hide(profile.person.id));
              },
            ),
    );
  }
}
