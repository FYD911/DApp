import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../settings_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings_session.dart';

class St09ContactExclusionScreen extends ConsumerWidget {
  const St09ContactExclusionScreen({super.key});
  Future<void> _block(BuildContext context, WidgetRef ref, String title) async {
    final value = await editDesignText(context, title: title, initialValue: '');
    if (context.mounted && value != null && value.isNotEmpty) {
      ref
          .read(settingsBlockListProvider.notifier)
          .update((entries) => {...entries, value.trim()});
      showChatNotice(
        context,
        title,
        'This entry was added to your local blocked list.',
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => SettingsPage(
    title: 'Contact exclusion',
    body: ScreenColumn(
      children: [
        const DesignHeading('Hide from people I know'),
        ScreenColumn(
          gap: 8,
          children: [
            const SettingsToggle(
              'Hide from my contacts',
              darkOnKnob: true,
              initial: true,
            ),
            DesignRow(
              title: 'Block a phone number',
              subtitle: '',
              onTap: () async {
                final advice = await openDesignSheet(context, 32);
                if (context.mounted && advice?.confirmed == true) {
                  await _block(context, ref, 'Block a phone number');
                }
              },
            ),
            DesignRow(
              title: 'Block an email',
              subtitle: '',
              onTap: () => _block(context, ref, 'Block an email'),
            ),
          ],
        ),
        const DesignCopy(
          'Numbers are matched on your phone, never uploaded.',
          size: 13,
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/profile/pr-01')),
  );
}
