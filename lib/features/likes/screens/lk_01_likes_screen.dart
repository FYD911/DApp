import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../likes_session.dart';
import '../likes_widgets.dart';

class Lk01LikesScreen extends ConsumerWidget {
  const Lk01LikesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final filter = ref.watch(likesFiltersProvider);
    final hidden = ref.watch(hiddenLikesProvider);
    final deleted = ref.watch(deletedLikesProvider);
    final ages = filter.age.split(' to ').map(int.parse).toList();
    final distance = int.parse(filter.distance.split(' ')[1]);
    final profiles = repo.incomingLikes
        .where((id) => !hidden.containsKey(id) && !deleted.contains(id))
        .map(repo.discoverProfile)
        .where(
          (profile) =>
              !filter.applied ||
              ((!filter.verified || profile.signals) &&
                  (!filter.withNote || profile.person.id == 'person-0') &&
                  profile.person.age >= ages.first &&
                  profile.person.age <= ages.last &&
                  profile.distance <= distance),
        )
        .toList();
    switch (filter.sort) {
      case LikeSort.recommended:
        break;
      case LikeSort.newest:
        profiles.sort(
          (a, b) => repo.incomingLikes
              .indexOf(b.person.id)
              .compareTo(repo.incomingLikes.indexOf(a.person.id)),
        );
      case LikeSort.nearest:
        profiles.sort((a, b) => a.distance.compareTo(b.distance));
      case LikeSort.lastOnline:
        profiles.sort((a, b) {
          const minutesSinceOnline = {
            'person-0': 5,
            'person-1': 60,
            'person-2': 30,
            'person-3': 12,
          };
          return minutesSinceOnline[a.person.id]!.compareTo(
            minutesSinceOnline[b.person.id]!,
          );
        });
    }

    return DiscoverPage(
      title: 'Likes',
      topLevel: true,
      headerTopPadding: 14,
      leading: const Padding(
        padding: EdgeInsets.all(10),
        child: DesignIcon('likes-empty', 24),
      ),
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              const DesignPill('New', selected: true),
              for (final (label, path) in [
                ('Filter', '05'),
                ('Sent', '03'),
                ('Connections', '04'),
                ('Maybe', '08'),
                ('Hidden', '09'),
              ])
                DesignPill(
                  label,
                  onPressed: () => context.push('/likes/lk-$path'),
                ),
            ],
          ),
          if (profiles.any((profile) => profile.person.id == 'person-0'))
            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => openLikeDetail(context, 'person-0'),
              child: DesignPanel(
                strong: true,
                child: Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Ava liked your Sunday prompt',
                      style: TextStyle(
                        color: AppColors.hot,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0,
                      ),
                    ),
                    Text(
                      '"${repo.likeNote}"',
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 15,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (profiles.isEmpty)
            const DesignCopy('No likes match these filters.')
          else
            LikeGrid(
              children: [
                for (final profile in profiles)
                  LikePhotoTile(
                    profile,
                    onTap: () => openLikeDetail(context, profile.person.id),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
