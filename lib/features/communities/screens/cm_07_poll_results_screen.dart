import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../community_widgets.dart';

class Cm07PollResultsScreen extends StatelessWidget {
  const Cm07PollResultsScreen({super.key});
  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Poll results",
    body: ScreenColumn(
      children: [
        const DesignHeading('Best first date?'),
        const ScreenColumn(
          gap: 10,
          children: [
            DesignProgress('Coffee and a walk', '46%', .46),
            DesignProgress('Dinner', '31%', .31),
            DesignProgress('An activity', '23%', .23),
          ],
        ),
        const DesignCopy('128 votes · results shown after you vote', size: 13),
      ],
    ),
    footer: AppButton(
      "Voice room",
      onPressed: () => context.push('/communities/cm-06'),
    ),
  );
}
