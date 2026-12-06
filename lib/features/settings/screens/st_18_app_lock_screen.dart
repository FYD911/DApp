import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../settings_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings_session.dart';
import '../../profile/profile_widgets.dart';

class St18AppLockScreen extends ConsumerWidget {
  const St18AppLockScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => SettingsPage(
    title: 'App lock',
    body: const ScreenColumn(
      children: [
        ChatHero(
          icon: 'passkey',
          title: 'App lock',
          subtitle: 'Ask for Face ID when the app opens.',
        ),
        SettingsToggle('Lock with Face ID', darkOnKnob: true, initial: true),
      ],
    ),
    footer: AppButton(
      'Log out: remember or forget this device',
      onPressed: () async {
        final choice = await pickProfileValue(context, 'Log out', const [
          'Remember this device',
          'Forget this device',
        ]);
        if (context.mounted && choice != null) {
          ref
              .read(settingsChoiceProvider.notifier)
              .update((items) => {...items, 'Device preference': choice});
          showChatNotice(context, 'Device preference saved', choice);
        }
      },
    ),
  );
}
