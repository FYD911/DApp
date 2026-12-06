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
import '../chat_widgets.dart';

enum _InboxView { yourTurn, theirTurn, queue }

class Ch01InboxScreen extends ConsumerStatefulWidget {
  const Ch01InboxScreen({this.showQueue = false, super.key});
  final bool showQueue;
  @override
  ConsumerState<Ch01InboxScreen> createState() => _Ch01InboxScreenState();
}

class _Ch01InboxScreenState extends ConsumerState<Ch01InboxScreen> {
  late _InboxView _view = widget.showQueue
      ? _InboxView.queue
      : _InboxView.yourTurn;

  @override
  void didUpdateWidget(covariant Ch01InboxScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showQueue != oldWidget.showQueue) {
      _view = widget.showQueue ? _InboxView.queue : _InboxView.yourTurn;
    }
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
    final removed = ref.watch(removedChatsProvider);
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
      if (archived.contains(entry.key) || removed.contains(entry.key))
        return false;
      final sentLast = entry.value.$1.startsWith('You:');
      return switch (_view) {
        _InboxView.yourTurn => true,
        _InboxView.theirTurn => sentLast,
        _InboxView.queue => !sentLast,
      };
    }).toList();
    return DiscoverPage(
      title: 'Chats',
      topLevel: true,
      headerTopPadding: 14,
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
              ])
                DesignPill(
                  label,
                  selected: _view == view,
                  onPressed: () => setState(() => _view = view),
                ),
              DesignPill(
                'Archived',
                onPressed: () => context.push('/chats/ch-15'),
              ),
              DesignPill(
                'Search',
                onPressed: () => context.push('/chats/ch-14'),
              ),
              DesignPill(
                'Reply queue',
                selected: _view == _InboxView.queue,
                onPressed: () => context.push('/chats/ch-21'),
              ),
              DesignPill(
                'Unmatched',
                onPressed: () => context.push('/chats/ch-17'),
              ),
            ],
          ),
          const Text(
            'New matches',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0,
              color: AppColors.muted,
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 12,
              children: [
                for (final id in {
                  ...repo.newMatches,
                  ...connections,
                }.difference(removed))
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => openChatThread(context, id),
                    child: Column(
                      spacing: 4,
                      children: [
                        ChatInitial(
                          repo.discoverProfile(id).person.name,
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
          Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Messages',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0,
                  color: AppColors.muted,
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
                        minHeight: 66,
                        subtitle: entry.value.$1,
                        leading: ChatInitial(
                          repo.discoverProfile(entry.key).person.name,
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
        ],
      ),
    );
  }
}
