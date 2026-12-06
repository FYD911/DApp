import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../community_widgets.dart';

class Cm18ActivityScreen extends StatelessWidget {
  const Cm18ActivityScreen({super.key});
  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Feed activity",
    body: ScreenColumn(
      children: [
        const DesignHeading('Activity'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (name, age, detail, time) in const [
              ('Zara', 29, 'replied to your post', '5m'),
              ('Noah', 30, 'loved your comment', '1h'),
              ('Omar', 32, 'replied in a thread you joined', '3h'),
            ])
              DesignRow(
                minHeight: 67,
                title: '$name, $age',
                subtitle: detail,
                leading: CommunityInitial(name),
                trailing: DesignCopy(time, size: 13),
                onTap: () => context.push('/communities/cm-11'),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/discover/ds-01')),
  );
}
