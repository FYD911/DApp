import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds14SecondLookScreen extends ConsumerWidget {
  const Ds14SecondLookScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final state = ref.watch(discoverProvider);
    final candidates = state.passed.isEmpty ? repo.secondLookIds : state.passed;
    final cards = candidates
        .where((id) => !state.hidden.contains(id) && !state.liked.contains(id))
        .map(repo.discoverProfile);
    return DiscoverPage(
      title: 'Second look',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignNotice(
            'second-look-notice',
            'Second look: people you passed who may suit you better now.',
          ),
          if (cards.isEmpty)
            const DesignCopy('No profiles to revisit right now.')
          else
            LayoutBuilder(
              builder: (context, constraints) => Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final profile in cards)
                    SizedBox(
                      width: (constraints.maxWidth - 10) / 2,
                      child: DiscoverProfileTile(profile, height: 190),
                    ),
                ],
              ),
            ),
        ],
      ),
      footer: AppButton(
        'Out of likes',
        onPressed: () => context.push('/discover/ds-13'),
      ),
    );
  }
}
