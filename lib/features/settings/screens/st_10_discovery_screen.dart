import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';

class St10DiscoveryScreen extends StatelessWidget {
  const St10DiscoveryScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "Discovery settings",
    body: ScreenColumn(
      children: [
        const DesignHeading('Discovery'),
        const ScreenColumn(
          gap: 10,
          children: [
            SettingsToggle('Mutual Pick', initial: true),
            SettingsToggle('Slow Mode', subtitle: '3 a day', initial: false),
            SettingsToggle('Widen automatically when I run out', initial: true),
            SettingsChoice('Show me', 'Daily Picks first', [
              'Daily Picks first',
              'Newest first',
              'Nearby first',
            ]),
          ],
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/profile/pr-01')),
  );
}
