import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/contacts_data.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch14SearchScreen extends ConsumerStatefulWidget {
  const Ch14SearchScreen({super.key});

  @override
  ConsumerState<Ch14SearchScreen> createState() => _Ch14SearchScreenState();
}

class _Ch14SearchScreenState extends ConsumerState<Ch14SearchScreen> {
  final _query = TextEditingController();

  @override
  void initState() {
    super.initState();
    _query.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final removed = ref.watch(removedChatsProvider);
    final results = demoMatchSearch.where(
      (entry) =>
          !removed.contains(entry.$1) &&
          '${repo.discoverProfile(entry.$1).nameAndAge} ${entry.$2}'
              .toLowerCase()
              .contains(_query.text.trim().toLowerCase()),
    );

    return DiscoverPage(
      title: 'Match search',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DesignField(label: 'Search matches', hint: 'Ava', controller: _query),
          Column(
            spacing: 8,
            children: [
              for (final (id, subtitle) in results)
                DesignRow(
                  title: repo.discoverProfile(id).nameAndAge,
                  subtitle: subtitle,
                  leading: ChatInitial(repo.discoverProfile(id).person.name),
                  trailing: const SizedBox.shrink(),
                  onTap: () => openChatThread(context, id),
                ),
              if (results.isEmpty) const DesignCopy('No matches found.'),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Archived chats',
        onPressed: () => context.push('/chats/ch-15'),
      ),
    );
  }
}
