import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/discover_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_widgets.dart';

class Ds11SpacesScreen extends ConsumerWidget {
  const Ds11SpacesScreen({super.key});

  void _open(BuildContext context, DiscoverSpace space) => context.push(
    Uri(
      path: '/discover/ds-12',
      queryParameters: {'space': space.id},
    ).toString(),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    return DiscoverPage(
      title: 'Explore spaces',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Explore spaces'),
          const DesignCopy(
            'Join a space to see people who want the same thing right now.',
          ),
          Column(
            spacing: 8,
            children: [
              for (final space in repo.spaces)
                DesignRow(
                  icon: space.icon,
                  title: space.title,
                  subtitle: space.description,
                  onTap: () => _open(context, space),
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Space card stack',
        onPressed: () => _open(context, repo.discoverSpace(null)),
      ),
    );
  }
}
