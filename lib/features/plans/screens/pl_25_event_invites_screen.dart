import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_session.dart';
import '../plan_widgets.dart';

class Pl25EventInvitesScreen extends ConsumerStatefulWidget {
  const Pl25EventInvitesScreen({super.key});

  @override
  ConsumerState<Pl25EventInvitesScreen> createState() =>
      _Pl25EventInvitesScreenState();
}

class _Pl25EventInvitesScreenState
    extends ConsumerState<Pl25EventInvitesScreen> {
  final _selected = {'person-0'};
  static const _invite = 'Join me at Singles dinner, Fitzroy on Thu 12 Dec?';

  @override
  Widget build(BuildContext context) => PlansPage(
    title: 'Invite matches to event',
    body: ScreenColumn(
      children: [
        const DesignHeading('Invite matches'),
        const DesignCopy('They get an invite in your chat.'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (id, name) in const [
              ('person-0', 'Ava'),
              ('person-2', 'Liam'),
              ('person-5', 'Mia'),
            ])
              DesignRadioCard(
                name,
                detail: 'Dating match',
                selected: _selected.contains(id),
                onTap: () => setState(() {
                  if (!_selected.remove(id)) _selected.add(id);
                }),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Partner ticket listings',
      onPressed: () {
        ref
            .read(localMessagesProvider.notifier)
            .update(
              (messages) => {
                ...messages,
                for (final id in _selected)
                  if (!(messages[id]?.any(
                        (message) => message.text == _invite,
                      ) ??
                      false))
                    id: [...?messages[id], const LocalChatMessage(_invite)],
              },
            );
        context.push('/plans/pl-23');
      },
    ),
  );
}
