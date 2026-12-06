import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../likes/likes_session.dart';
import '../discover_extras_state.dart';
import '../discover_widgets.dart';

class Ds20ExploreMoreScreen extends ConsumerWidget {
  const Ds20ExploreMoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref
        .watch(mockRepositoryProvider)
        .discoverProfile('person-6');
    return DiscoverPage(
      title: 'Explore more matches',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          const DesignNotice(
            'explore-notice',
            'Just outside your criteria. Worth a look.',
          ),
          ProfilePhoto(
            profile: profile,
            height: 330,
            overlay: const Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DesignHeading('Omar, 32'),
                    DesignCopy('Footscray · Explore match', size: 13),
                  ],
                ),
              ),
            ),
          ),
          DesignRow(
            title: 'Why you matched',
            subtitle: 'Same values on family and faith',
            onTap: () async {
              final result = await openDesignSheet(context, 50);
              if (context.mounted && result?.confirmed == true) {
                context.push('/discover/ds-07?profile=${profile.person.id}');
              }
            },
          ),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DesignPill('Long-term'),
              DesignPill('Wants kids'),
              DesignPill('34 km away'),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Maybe list',
        onPressed: () {
          ref
              .read(maybeListProvider.notifier)
              .update((ids) => Set.unmodifiable({...ids, profile.person.id}));
          ref
              .read(removedMaybeProvider.notifier)
              .update(
                (ids) => Set.unmodifiable(
                  ids.where((id) => id != profile.person.id),
                ),
              );
          context.push('/likes/lk-08');
        },
      ),
    );
  }
}
