import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';

class St14SecurityScreen extends StatelessWidget {
  const St14SecurityScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "Login and security",
    body: ScreenColumn(
      children: [
        const DesignHeading('Login and security'),
        const ScreenColumn(
          gap: 10,
          children: [
            SettingsDemoRow(
              'Passkeys',
              '1',
              'One demo passkey is registered for this account.',
            ),
            SettingsChoice('Email code', 'On', ['On', 'Off']),
            SettingsDemoRow(
              'Apple',
              'Connected',
              'Apple is connected in the demo account.',
            ),
            SettingsDemoRow(
              'Devices',
              'iPhone 15, iPad',
              'Demo active devices: iPhone 15 and iPad.',
            ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      "App lock",
      onPressed: () => context.push('/settings/st-18'),
    ),
  );
}
