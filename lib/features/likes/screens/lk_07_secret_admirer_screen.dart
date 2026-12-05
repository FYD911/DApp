import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../likes_session.dart';
import '../likes_widgets.dart';

class Lk07SecretAdmirerScreen extends ConsumerWidget {
  const Lk07SecretAdmirerScreen({super.key});
  static const _answer = 'person-5';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final guess = ref.watch(secretGuessProvider);
    return DiscoverPage(
      title: 'Secret Admirer',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Secret Admirer'),
          const DesignCopy('One of these 3 liked you. Guess right to match.'),
          LikeGrid(
            columns: 3,
            children: [
              for (final id in repo.secretAdmirers)
                LikePhotoTile(
                  repo.discoverProfile(id),
                  height: 150,
                  showName: guess == _answer && id == _answer,
                  onTap: () {
                    if (ref.read(secretGuessProvider) != null) return;
                    ref.read(secretGuessProvider.notifier).state = id;
                    if (id == _answer) {
                      ref
                          .read(restoredConnectionsProvider.notifier)
                          .update((ids) => Set.unmodifiable({...ids, id}));
                    }
                  },
                ),
            ],
          ),
          DesignCopy(switch (guess) {
            null =>
              'Guess right and you match. Guess wrong and they stay secret.',
            _answer =>
              'You matched with ${repo.discoverProfile(_answer).person.name}!',
            _ => 'Your admirer stays secret this time.',
          }, size: 13),
        ],
      ),
      footer: AppButton(
        'Like detail',
        onPressed: () =>
            openLikeDetail(context, guess == _answer ? _answer : 'person-0'),
      ),
    );
  }
}
