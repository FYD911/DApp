import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/contacts_data.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch15ArchiveScreen extends ConsumerWidget {
  const Ch15ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final archived = {
      ...ref.watch(demoArchivedThreadsProvider),
      ...ref.watch(archivedChatsProvider),
    };
    final removed = ref.watch(removedChatsProvider);
    final visible = archived.where((id) => !removed.contains(id));
    return DiscoverPage(
      title: 'Archived chats',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Archived'),
          Column(
            spacing: 8,
            children: [
              for (final id in visible)
                DesignRow(
                  title: repo.discoverProfile(id).nameAndAge,
                  subtitle: demoArchivedChats[id] ?? 'Archived just now',
                  leading: ChatInitial(
                    repo.discoverProfile(id).person.name,
                    colors: id == 'person-5'
                        ? const [AppColors.rich, AppColors.maroon]
                        : null,
                  ),
                  trailing: const DesignCopy('Unarchive', size: 13),
                  onTap: () {
                    ref
                        .read(demoArchivedThreadsProvider.notifier)
                        .update((ids) => {...ids}..remove(id));
                    ref
                        .read(archivedChatsProvider.notifier)
                        .update((ids) => {...ids}..remove(id));
                  },
                ),
              if (visible.isEmpty) const DesignCopy('No archived chats.'),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Reply queue',
        onPressed: () => context.go('${MainTab.chats.path}?queue=1'),
      ),
    );
  }
}
