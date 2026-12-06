import '../../sheets/sheet_navigation.dart';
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
        ScreenColumn(
          gap: 8,
          children: [
            const SettingsLink('How Daily Picks work', '', '/discover/ds-01'),
            DesignRow(
              title: 'First-run intro',
              subtitle: '',
              onTap: () async {
                final result = await openDesignSheet(context, 54);
                if (context.mounted && result?.confirmed == true) {
                  await openDesignSheet(context, 31);
                }
              },
            ),
            const SettingsLink('Planning a date', '', '/plans/pl-02'),
            const SettingsLink('Safety tools', '', '/safety/sf-01'),
            const SettingsLink('Coaching weeks', '', '/coaching'),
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
