import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_extras_state.dart';
import '../../discover/discover_widgets.dart';
import '../likes_session.dart';
import '../likes_widgets.dart';

class Lk08MaybeScreen extends ConsumerWidget {
  const Lk08MaybeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final saved = ref.watch(maybeListProvider);
    final removed = ref.watch(removedMaybeProvider);
    final entries = {
      for (final (id, detail, countdown) in repo.maybeLikes)
        id: (detail, countdown),
      for (final id in saved) id: ('Saved just now', '7 days'),
    }..removeWhere((id, _) => removed.contains(id));
    return DiscoverPage(
      title: 'Maybe list',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Maybe'),
          const DesignCopy(
            'Saved for later. They come back in about a week if you both still match.',
          ),
          Column(
            spacing: 8,
            children: [
              for (final entry in entries.entries)
                DesignRow(
                  title: repo.discoverProfile(entry.key).nameAndAge,
                  subtitle: entry.value.$1,
                  minHeight: 66,
                  leading: DiscoverInitial(
                    repo.discoverProfile(entry.key).person.name[0],
                  ),
                  trailing: DesignCopy(entry.value.$2, size: 13),
                  onTap: () => openLikeDetail(context, entry.key),
                ),
              if (entries.isEmpty)
                const DesignCopy('No likes saved for later.'),
            ],
          ),
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: DesignNotice(
              'likes-plus',
              '1 free save each week. Plus gets 10.',
            ),
          ),
        ],
      ),
      footer: AppButton(
        'Saved for later',
        onPressed: () async {
          final result = await openDesignSheet(context, 60);
          if (!context.mounted || result?.confirmed != true || entries.isEmpty)
            return;
          final id = await showDialog<String>(
            context: context,
            builder: (context) => SimpleDialog(
              title: const Text('Saved for later'),
              children: [
                for (final id in entries.keys)
                  SimpleDialogOption(
                    onPressed: () => Navigator.pop(context, id),
                    child: Text(
                      'Remove ${repo.discoverProfile(id).person.name} from Maybe',
                    ),
                  ),
                SimpleDialogOption(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ],
            ),
          );
          if (context.mounted && id != null) {
            ref
                .read(removedMaybeProvider.notifier)
                .update((ids) => Set.unmodifiable({...ids, id}));
          }
        },
      ),
    );
  }
}
