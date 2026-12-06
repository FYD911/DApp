import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../plan_widgets.dart';

import '../../../data/mock/plans_data.dart';
import '../../communities/community_widgets.dart';

class Pl18SquadScreen extends StatelessWidget {
  const Pl18SquadScreen({super.key});
  @override
  Widget build(BuildContext context) => PlansPage(
    title: 'Squad centre',
    footerBand: false,
    body: ScreenColumn(
      children: [
        const DesignHeading('Squad: Brunch club'),
        const DesignCopy('4 members · expires in 14 days'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (name, age, status) in squadMembers)
              DesignRow(
                title: '$name, $age',
                subtitle: status,
                minHeight: 68,
                leading: CommunityInitial(name),
              ),
          ],
        ),
        DesignRow(
          title: 'Plan an activity',
          subtitle: '',
          onTap: () => context.push('/plans/pl-08'),
        ),
      ],
    ),
    footer: AppButton(
      'Squad discover deck',
      onPressed: () => context.push('/plans/pl-26'),
    ),
  );
}
