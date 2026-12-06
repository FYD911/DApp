import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';

class St19LanguageScreen extends StatelessWidget {
  const St19LanguageScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "Language",
    body: ScreenColumn(
      children: [
        const DesignHeading('Language'),
        const ScreenColumn(
          gap: 8,
          children: [
            SettingsChoice('App language', 'English', [
              'English',
              'Urdu',
              'Spanish',
            ]),
            SettingsChoice('Translate messages into', 'Urdu', [
              'Urdu',
              'English',
              'Spanish',
            ]),
            SettingsToggle(
              'Translate automatically',
              initial: false,
              greyOff: true,
            ),
          ],
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/profile/pr-01')),
  );
}
