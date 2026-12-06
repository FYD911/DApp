import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../settings_widgets.dart';

class St20TutorialsScreen extends StatelessWidget {
  const St20TutorialsScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "Tutorials",
    body: ScreenColumn(
      children: [
        const DesignHeading('Tutorials'),
        const ScreenColumn(
          gap: 8,
          children: [
            SettingsLink('How Daily Picks work', '', '/discover/ds-01'),
            SettingsLink('Planning a date', '', '/plans/pl-02'),
            SettingsLink('Safety tools', '', '/safety/sf-01'),
            SettingsLink('Coaching weeks', '', '/coaching'),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Pre-permission explainer',
      onPressed: () => showChatNotice(
        context,
        'Before granting permission',
        'The app explains why a permission is needed before asking. You can change your choice in Settings.',
      ),
    ),
  );
}
