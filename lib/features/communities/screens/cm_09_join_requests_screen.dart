import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../community_widgets.dart';

class Cm09JoinRequestsScreen extends StatelessWidget {
  const Cm09JoinRequestsScreen({super.key});
  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Join requests",
    body: ScreenColumn(
      children: [
        const DesignHeading('Your requests'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (group, status) in const [
              ('Inner North Book Club', 'Pending'),
              ('Muslim Professionals AU', 'Approved'),
              ('Run Club Richmond', 'Rejected'),
            ])
              DesignRow(
                title: group,
                subtitle: '',
                trailing: DesignCopy(status, size: 13),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      "Stories viewer",
      onPressed: () => context.push('/communities/cm-04'),
    ),
  );
}
