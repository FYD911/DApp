import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

class Pl25EventInvitesScreen extends StatefulWidget {
  const Pl25EventInvitesScreen({super.key});
  @override
  State<Pl25EventInvitesScreen> createState() => _Pl25EventInvitesScreenState();
}

class _Pl25EventInvitesScreenState extends State<Pl25EventInvitesScreen> {
  final _invited = <String>{};

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Invite matches to event",
    body: ScreenColumn(
      children: [
        const DesignHeading('Invite matches'),
        const DesignCopy('They get an invite in your chat.'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final name in ['Ava', 'Liam', 'Mia'])
              DesignRow(
                title: name,
                subtitle: 'Dating match',
                leading: ChatInitial(name),
                trailing: DesignSwitch(enabled: _invited.contains(name)),
                onTap: () => setState(() {
                  if (!_invited.remove(name)) _invited.add(name);
                }),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      "Partner ticket listings",
      onPressed: () => context.push('/plans/pl-23'),
    ),
  );
}
