import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../communities/community_session.dart';
import '../chat_widgets.dart';

class Ch20NewGroupScreen extends ConsumerStatefulWidget {
  const Ch20NewGroupScreen({super.key});

  @override
  ConsumerState<Ch20NewGroupScreen> createState() => _Ch20NewGroupScreenState();
}

class _Ch20NewGroupScreenState extends ConsumerState<Ch20NewGroupScreen> {
  final _name = TextEditingController();
  final _selected = {'person-2', 'person-4'};

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    return ChatPage(
      title: 'New group chat',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('New group'),
          DesignField(
            label: 'Group name',
            hint: 'Sunday hikers',
            controller: _name,
          ),
          const DesignCopy('Add people (up to 8)'),
          Column(
            spacing: 8,
            children: [
              for (final id in const ['person-2', 'person-4', 'person-6'])
                DesignRow(
                  title: repo.discoverProfile(id).nameAndAge,
                  subtitle: 'Friendship',
                  minHeight: 66,
                  leading: ChatInitial(repo.discoverProfile(id).person.name),
                  trailing: DesignCopy(
                    _selected.contains(id) ? 'Added' : 'Add',
                    size: 13,
                  ),
                  onTap: () => setState(() {
                    if (!_selected.remove(id)) _selected.add(id);
                  }),
                ),
            ],
          ),
          const DesignCopy(
            'Groups are only for Friendship and Communities.',
            size: 13,
          ),
        ],
      ),
      footer: AppButton(
        'Group chat',
        onPressed: () {
          if (_selected.isEmpty) {
            showChatNotice(
              context,
              'Add people',
              'Choose at least one person for this group.',
            );
            return;
          }
          final name = _name.text.trim();
          ref.read(communityChatProvider.notifier).state = CommunityChat(
            name.isEmpty ? 'Sunday hikers' : name,
            _selected.length + 1,
          );
          context.push('/communities/cm-05');
        },
      ),
    );
  }
}
