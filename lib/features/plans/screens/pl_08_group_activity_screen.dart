import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../plan_widgets.dart';

import '../../../data/mock/plans_data.dart';
import '../../communities/community_widgets.dart';

class Pl08GroupActivityScreen extends StatelessWidget {
  const Pl08GroupActivityScreen({super.key});
  @override
  Widget build(BuildContext context) => PlansPage(
    title: 'Group activity',
    footerBand: false,
    body: ScreenColumn(
      children: [
        const DesignHeading('Saturday bouldering'),
        const DesignCopy('Hosted by Liam · 4 of 6 going'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (name, age, status) in boulderingParticipants)
              DesignRow(
                title: '$name, $age',
                subtitle: status,
                leading: CommunityInitial(name),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton('Game', onPressed: () => context.push('/chats/ch-04')),
  );
}
