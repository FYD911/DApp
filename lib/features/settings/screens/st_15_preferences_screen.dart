import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';

class St15PreferencesScreen extends StatelessWidget {
  const St15PreferencesScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "App preferences",
    body: ScreenColumn(
      children: [
        const DesignHeading('App preferences'),
        const ScreenColumn(
          gap: 8,
          children: [
            SettingsChoice('Theme', 'System', ['System', 'Dark', 'Light']),
            SettingsToggle(
              'Autoplay videos',
              darkOnKnob: true,
              initial: false,
              greyOff: true,
            ),
            SettingsToggle(
              'Data saver',
              darkOnKnob: true,
              initial: false,
              greyOff: true,
            ),
            SettingsToggle(
              'Haptics',
              darkOnKnob: true,
              initial: true,
              greyOff: true,
            ),
            SettingsChoice('Units', 'cm, km', ['cm, km', 'ft, mi']),
          ],
        ),
      ],
    ),
    footer: AppButton(
      "Tutorials",
      onPressed: () => context.push('/settings/st-20'),
    ),
  );
}
