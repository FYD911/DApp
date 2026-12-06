import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';

class St02PrivacyScreen extends StatelessWidget {
  const St02PrivacyScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    stackedFooter: true,
    title: "Privacy and visibility",
    footerBand: true,
    body: ScreenColumn(
      children: [
        const DesignHeading('Privacy'),
        const ScreenColumn(
          gap: 10,
          children: [
            SettingsChoice('Who can message me', 'Verified people', [
              'Verified people',
              'Matches',
              'Nobody',
            ]),
            SettingsToggle(
              'My Move',
              initial: false,
              subtitle: 'Only I message first',
            ),
            SettingsToggle('Incognito in Dating', initial: false),
            SettingsToggle('Incognito in Marriage', initial: true),
            SettingsToggle('Show online status', initial: false),
            SettingsToggle('Hide my age', initial: false),
            SettingsToggle('Let others recommend my profile', initial: true),
          ],
        ),
      ],
    ),
    footer: ScreenColumn(
      gap: 8,
      children: [
        AppButton(
          'Chat export',
          minHeight: 52,
          onPressed: () => context.push('/chats/ch-18'),
        ),
        AppButton(
          'Visibility preview',
          primary: false,
          outlined: true,
          minHeight: 52,
          onPressed: () => context.push('/settings/st-08'),
        ),
      ],
    ),
  );
}
