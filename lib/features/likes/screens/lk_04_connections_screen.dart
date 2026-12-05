import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../chats/chat_session.dart';
import '../../discover/discover_widgets.dart';
import '../likes_session.dart';

class Lk04ConnectionsScreen extends ConsumerStatefulWidget {
  const Lk04ConnectionsScreen({super.key});
  @override
  ConsumerState<Lk04ConnectionsScreen> createState() =>
      _Lk04ConnectionsScreenState();
}

class _Lk04ConnectionsScreenState extends ConsumerState<Lk04ConnectionsScreen> {
  bool _closed = false;

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final restored = ref.watch(restoredConnectionsProvider);
    final closed = repo.closedConnections
        .where((item) => !restored.contains(item.$1))
        .toList();
    final matched = [
      ...repo.connections,
      for (final id in restored) (id, 'Matched just now · Dating'),
    ];

    Future<void> rematch(String id) async {
      final profile = repo.discoverProfile(id);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Rematch with ${profile.person.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Rematch'),
            ),
          ],
        ),
      );
      if (!mounted || confirmed != true) return;
      ref
          .read(restoredConnectionsProvider.notifier)
          .update((ids) => Set.unmodifiable({...ids, id}));
      setState(() => _closed = false);
    }

    return DiscoverPage(
      title: 'Connections',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            children: [
              DesignPill(
                'Active',
                selected: !_closed,
                onPressed: () => setState(() => _closed = false),
              ),
              DesignPill(
                'Closed',
                selected: _closed,
                onPressed: () => setState(() => _closed = true),
              ),
            ],
          ),
          Column(
            spacing: 8,
            children: [
              if (!_closed)
                for (final (id, detail) in matched)
                  DesignRow(
                    title: repo.discoverProfile(id).nameAndAge,
                    subtitle: detail,
                    leading: DiscoverInitial(
                      repo.discoverProfile(id).person.name[0],
                    ),
                    onTap: () => openChatThread(context, id),
                  ),
              for (final (id, detail) in closed)
                DesignRow(
                  title: repo.discoverProfile(id).nameAndAge,
                  subtitle: detail,
                  leading: DiscoverInitial(
                    repo.discoverProfile(id).person.name[0],
                  ),
                  trailing: DesignPill('Rematch', onPressed: () => rematch(id)),
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Expired match',
        onPressed: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Expired match'),
            content: const Text(
              'You can request a rematch from the Closed list.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
