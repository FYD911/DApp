import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/discover_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_extras_state.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds21RecentlyPassedScreen extends ConsumerWidget {
  const Ds21RecentlyPassedScreen({super.key});

  Future<void> _rewind(
    BuildContext context,
    WidgetRef ref,
    DiscoverProfile profile,
  ) async {
    final undo = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rewind confirm'),
        content: Text('Bring ${profile.person.name} back to your suggestions?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Undo pass'),
          ),
        ],
      ),
    );
    if (!context.mounted || undo != true) return;
    final id = profile.person.id;
    ref.read(discoverProvider.notifier).rewind(id);
    ref
        .read(rewoundFixtureProvider.notifier)
        .update((ids) => Set.unmodifiable({...ids, id}));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final state = ref.watch(discoverProvider);
    final rewound = ref.watch(rewoundFixtureProvider);
    final entries =
        {
          for (final (id, label) in repo.recentlyPassed)
            if (!rewound.contains(id)) id: label,
          for (final id in state.passed.toList().reversed)
            id: 'Passed this session',
        }..removeWhere(
          (id, _) => state.hidden.contains(id) || state.liked.contains(id),
        );
    return DiscoverPage(
      title: 'Recently passed',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          const DesignHeading('Recently passed'),
          const DesignCopy('Passed by mistake? Undo free within 24 hours.'),
          Column(
            spacing: 8,
            children: [
              for (final entry in entries.entries)
                _PassedRow(
                  profile: repo.discoverProfile(entry.key),
                  subtitle: entry.value,
                  onUndo: () =>
                      _rewind(context, ref, repo.discoverProfile(entry.key)),
                ),
              if (entries.isEmpty)
                const DesignCopy('No recent passes to undo.'),
            ],
          ),
        ],
      ),
      footer: entries.isEmpty
          ? null
          : AppButton(
              'Rewind confirm',
              onPressed: () => _rewind(
                context,
                ref,
                repo.discoverProfile(entries.keys.first),
              ),
            ),
    );
  }
}

class _PassedRow extends StatelessWidget {
  const _PassedRow({
    required this.profile,
    required this.subtitle,
    required this.onUndo,
  });
  final DiscoverProfile profile;
  final String subtitle;
  final VoidCallback onUndo;
  @override
  Widget build(BuildContext context) => DesignRow(
    title: profile.nameAndAge,
    subtitle: subtitle,
    leading: DiscoverInitial(profile.person.name[0]),
    trailing: const DesignCopy('Undo', size: 13),
    onTap: onUndo,
    minHeight: 66,
  );
}
