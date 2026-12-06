import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';
import '../../communities/community_widgets.dart';

class St17MutualFriendsScreen extends StatelessWidget {
  const St17MutualFriendsScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "Friends in common",
    body: ScreenColumn(
      children: [
        const DesignHeading('Friends in common'),
        const ScreenColumn(
          gap: 8,
          children: [
            DesignRow(
              title: 'Zara, 29',
              subtitle: '2 friends in common',
              leading: CommunityInitial('Zara'),
            ),
            DesignRow(
              title: 'Mia, 28',
              subtitle: '1 friend in common',
              leading: CommunityInitial('Mia'),
            ),
          ],
        ),
        const SettingsToggle(
          'Use my contacts for this',
          darkOnKnob: true,
          initial: true,
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/profile/pr-01')),
  );
}
