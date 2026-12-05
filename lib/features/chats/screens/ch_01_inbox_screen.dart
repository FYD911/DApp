import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_extras_state.dart';
import '../../discover/discover_widgets.dart';
import '../../likes/likes_session.dart';
import '../chat_session.dart';

enum _InboxView { yourTurn, theirTurn, archived }

class Ch01InboxScreen extends ConsumerStatefulWidget {
  const Ch01InboxScreen({super.key});
  @override
  ConsumerState<Ch01InboxScreen> createState() => _Ch01InboxScreenState();
}

class _Ch01InboxScreenState extends ConsumerState<Ch01InboxScreen> {
  _InboxView _view = _InboxView.yourTurn;
  String _query = '';

  Future<void> _search() async {
    final query = await editDesignText(
      context,
      title: 'Search messages',
      initialValue: _query,
    );
    if (mounted && query != null) setState(() => _query = query.trim());
  }

  void _toggleArchive(String id) {
    ref.read(archivedChatsProvider.notifier).update((ids) {
      final changed = {...ids};
      if (!changed.remove(id)) changed.add(id);
      return Set.unmodifiable(changed);
    });
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final instant = ref.watch(instantMatchProvider);
    final archived = ref.watch(archivedChatsProvider);
    final local = ref.watch(localMessagesProvider);
    final connections = ref.watch(restoredConnectionsProvider);
    final entries = {
      if (instant != null)
        'person-3': ('Instant Match · ${instant.zone}', 'Now'),
      for (final (id, preview, time) in repo.inbox) id: (preview, time),
      for (final id in local.keys)
        id: (
          local[id]!.last.text.isEmpty
              ? 'You: Photo'
              : 'You: ${local[id]!.last.text}',
          'Now',
        ),
    };
    final filtered = entries.entries.where((entry) {
      final archivedEntry = archived.contains(entry.key);
      if (_view == _InboxView.archived ? !archivedEntry : archivedEntry)
        return false;
      if (_view == _InboxView.theirTurn && !entry.value.$1.startsWith('You:'))
        return false;
      final search =
          '${repo.discoverProfile(entry.key).nameAndAge} ${entry.value.$1}'
              .toLowerCase();
      return search.contains(_query.toLowerCase());
    }).toList();
    return DiscoverPage(
      title: 'Chats',
      topLevel: true,
      headerTopPadding: 14,
      leading: const Padding(
        padding: EdgeInsets.all(10),
        child: DesignIcon('space-coffee', 24),
      ),
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (label, view) in [
                ('Your turn', _InboxView.yourTurn),
                ('Their turn', _InboxView.theirTurn),
                ('Archived', _InboxView.archived),
              ])
                DesignPill(
                  label,
                  selected: _view == view,
                  onPressed: () => setState(() => _view = view),
                ),
              DesignPill(
                _query.isEmpty ? 'Search' : 'Search: $_query',
                onPressed: _search,
              ),
              DesignPill(
                'Reply queue',
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  showDragHandle: true,
                  builder: (sheetContext) => SafeArea(
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        for (final entry in entries.entries)
                          if (!archived.contains(entry.key) &&
                              !entry.value.$1.startsWith('You:'))
                            ListTile(
                              title: Text(
                                repo.discoverProfile(entry.key).nameAndAge,
                              ),
                              subtitle: Text(entry.value.$1),
                              onTap: () {
                                Navigator.pop(sheetContext);
                                openChatThread(context, entry.key);
                              },
                            ),
                      ],
                    ),
                  ),
                ),
              ),
              DesignPill(
                'Unmatched',
                onPressed: () => context.push('/likes/lk-04'),
              ),
            ],
          ),
          const Text(
            'New matches',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
              color: AppColors.text,
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 12,
              children: [
                for (final id in {...repo.newMatches, ...connections})
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => openChatThread(context, id),
                    child: Column(
                      spacing: 4,
                      children: [
                        DiscoverInitial(
                          repo.discoverProfile(id).person.name[0],
                          size: 60,
                          fontSize: 22,
                        ),
                        DesignCopy(
                          repo.discoverProfile(id).person.name,
                          size: 12,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const Text(
            'Messages',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
            ),
          ),
          Column(
            spacing: 8,
            children: [
              for (final entry in filtered)
                GestureDetector(
                  onLongPress: () => _toggleArchive(entry.key),
                  child: DesignRow(
                    title: repo.discoverProfile(entry.key).nameAndAge,
                    subtitle: entry.value.$1,
                    leading: DiscoverInitial(
                      repo.discoverProfile(entry.key).person.name[0],
                    ),
                    trailing: DesignCopy(entry.value.$2, size: 13),
                    onTap: () => openChatThread(context, entry.key),
                  ),
                ),
              if (filtered.isEmpty)
                const DesignCopy('No conversations to show.'),
            ],
          ),
        ],
      ),
    );
  }
}
