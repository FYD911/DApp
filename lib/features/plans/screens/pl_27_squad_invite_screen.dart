import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';
import '../../communities/community_widgets.dart';

class Pl27SquadInviteScreen extends StatefulWidget {
  const Pl27SquadInviteScreen({super.key});
  @override
  State<Pl27SquadInviteScreen> createState() => _Pl27SquadInviteScreenState();
}

class _Pl27SquadInviteScreenState extends State<Pl27SquadInviteScreen> {
  bool _joined = false;

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Squad invite landing",
    footerBand: false,
    body: ScreenColumn(
      children: [
        ChatHero(
          icon: 'recovery-phone',
          title: _joined ? 'Joined Brunch club' : 'Join Brunch club?',
          subtitle: 'Mia invited you to her squad of 4.',
        ),
        const ScreenColumn(
          gap: 8,
          children: [
            DesignRow(
              title: 'Zara, 29',
              subtitle: 'Mia · inviter',
              leading: CommunityInitial('Zara'),
            ),
            DesignRow(
              title: 'Aisha, 26',
              subtitle: 'Member',
              leading: CommunityInitial('Aisha'),
            ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      _joined ? 'Squad centre' : 'Squad invite accepted',
      onPressed: () {
        if (_joined) {
          context.go('/plans/pl-18');
        } else {
          setState(() => _joined = true);
        }
      },
    ),
  );
}
