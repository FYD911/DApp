import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';

class St04NotificationsScreen extends StatelessWidget {
  const St04NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "Notifications",
    body: ScreenColumn(
      children: [
        const DesignHeading('Notifications'),
        const ScreenColumn(
          gap: 8,
          children: [
            SettingsToggle('New matches', darkOnKnob: true, initial: true),
            SettingsToggle(
              'Messages',
              darkOnKnob: true,
              initial: true,
              preference: 'notification.messages',
            ),
            SettingsToggle(
              'Likes',
              subtitle: 'Daily digest',
              darkOnKnob: true,
              initial: true,
              preference: 'notification.likes',
            ),
            SettingsToggle(
              'Email',
              greyOff: true,
              darkOnKnob: true,
              initial: false,
              preference: 'notification.email',
            ),
            SettingsChoice('Quiet hours', '10 pm to 8 am', [
              '10 pm to 8 am',
              '9 pm to 7 am',
              'Off',
            ]),
          ],
        ),
      ],
    ),
    footer: AppButton(
      "Notification centre",
      onPressed: () => context.push('/notifications/nt-01'),
    ),
  );
}
