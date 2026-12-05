import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_widgets.dart';

class Ds28SpotlightScreen extends ConsumerWidget {
  const Ds28SpotlightScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    return DiscoverPage(
      title: 'Spotlight',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          const DesignNotice(
            'spotlight-notice',
            'Spotlight · paid row, clearly labelled',
          ),
          Row(
            spacing: 10,
            children: [
              for (final id in repo.spotlightIds)
                Expanded(
                  child: DiscoverProfileTile(
                    repo.discoverProfile(id),
                    height: 220,
                  ),
                ),
            ],
          ),
          const DesignCopy(
            'Spotlight never skips safety or fairness limits.',
            size: 13,
          ),
        ],
      ),
      footer: AppButton('Done', onPressed: () => context.go(discoverHome)),
    );
  }
}
