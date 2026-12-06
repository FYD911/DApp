import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

class Pl10ConciergeScreen extends StatelessWidget {
  const Pl10ConciergeScreen({super.key});
  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Concierge introduction",
    body: ScreenColumn(
      children: [
        const ChatHero(
          icon: 'recovery-phone',
          title: 'Concierge introduction',
          subtitle:
              'Our team hand-picks one introduction and books the first date.',
        ),
        const PlanTimeline(
          steps: [
            ('You opted in', ''),
            ('Team is looking', 'Usually 5 days'),
            ('Introduction ready', ''),
          ],
          completed: 1,
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/plans/pl-01')),
  );
}
