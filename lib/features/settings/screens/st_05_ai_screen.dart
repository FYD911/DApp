import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';

class St05AiScreen extends StatelessWidget {
  const St05AiScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "AI settings",
    body: ScreenColumn(
      children: [
        const DesignHeading('AI settings'),
        const ScreenColumn(
          gap: 8,
          children: [
            SettingsToggle(
              'AI help in profile',
              darkOnKnob: true,
              initial: true,
            ),
            SettingsToggle(
              'AI coach in chats',
              darkOnKnob: true,
              subtitle: 'Only when you open it',
              initial: true,
            ),
            SettingsToggle('Your Type card', initial: true, darkOnKnob: true),
          ],
        ),
        const DesignCopy('AI never sends anything without you.', size: 13),
      ],
    ),
    footer: AppButton(
      "Language",
      onPressed: () => context.push('/settings/st-19'),
    ),
  );
}
