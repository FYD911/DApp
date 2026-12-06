import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_session.dart';
import '../../discover/discover_widgets.dart';
import '../likes_session.dart';
import '../likes_widgets.dart';

class Lk03SentScreen extends ConsumerWidget {
  const Lk03SentScreen({super.key});

  Future<void> _choose(
    BuildContext context,
    WidgetRef ref,
    List<String> ids, {
    required bool withdraw,
  }) async {
    final repo = ref.read(mockRepositoryProvider);
    final id = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(withdraw ? 'Withdraw a like' : 'Upgrade a like to a Rose'),
        children: [
          for (final id in ids)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, id),
              child: Text(repo.discoverProfile(id).nameAndAge),
            ),
        ],
      ),
    );
    if (!context.mounted || id == null) return;
    if (withdraw) {
      ref
          .read(withdrawnLikesProvider.notifier)
          .update((entries) => Set.unmodifiable({...entries, id}));
      showDiscoverMessage(context, 'Like withdrawn');
    } else {
      final result = await openDesignSheet(context, 3);
      if (context.mounted && result?.confirmed == true) {
        final sent = ref
            .read(discoverProvider.notifier)
            .sendRose(id, result!.note);
        if (sent) showDiscoverMessage(context, 'Rose sent');
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final state = ref.watch(discoverProvider);
    final withdrawn = ref.watch(withdrawnLikesProvider);
    final items = {
      for (final (id, detail, status) in repo.sentLikes) id: (detail, status),
      for (final id in state.liked)
        if (!repo.sentLikes.any((item) => item.$1 == id))
          id: ('Liked this session', 'Pending'),
    }..removeWhere((id, _) => withdrawn.contains(id));
    final ids = items.keys.toList();
    return DiscoverPage(
      title: 'Sent and pending',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          const DesignHeading('Likes you sent'),
          Column(
            spacing: 8,
            children: [
              for (final entry in items.entries)
                Builder(
                  builder: (context) {
                    final profile = repo.discoverProfile(entry.key);
                    return DesignRow(
                      title: profile.nameAndAge,
                      subtitle: entry.value.$1,
                      minHeight: entry.key == 'person-5' ? 75 : 64,
                      verticalPadding: entry.key == 'person-5' ? 6 : 8,
                      leading: DiscoverInitial(profile.person.name[0]),
                      trailing: DesignCopy(
                        state.roseRecipient == entry.key
                            ? 'Rose sent'
                            : entry.value.$2,
                        size: 13,
                      ),
                      onTap: () => openLikeDetail(context, entry.key),
                    );
                  },
                ),
            ],
          ),
          if (ids.isNotEmpty) ...[
            DesignRow(
              title: 'Upgrade a like to a Rose',
              subtitle: '',
              onTap: () => _choose(context, ref, ids, withdraw: false),
            ),
            DesignRow(
              title: 'Withdraw a like',
              subtitle: '',
              onTap: () => _choose(context, ref, ids, withdraw: true),
            ),
          ] else
            const DesignCopy('No sent likes to show.'),
        ],
      ),
      footer: ids.isEmpty
          ? null
          : AppButton(
              'Priority interest confirm',
              onPressed: () => _choose(context, ref, ids, withdraw: false),
            ),
    );
  }
}
