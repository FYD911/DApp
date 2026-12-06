import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../settings_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings_session.dart';

class St07SubscriptionScreen extends ConsumerWidget {
  const St07SubscriptionScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ending = ref.watch(settingsSubscriptionCancelledProvider);
    return SettingsPage(
      title: 'Subscription',
      body: ScreenColumn(
        children: [
          DesignPanel(
            strong: true,
            child: ScreenColumn(
              gap: 10,
              children: [
                const Text(
                  'Plus',
                  style: TextStyle(
                    fontSize: 16,
                    height: 21 / 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
                DesignCopy(
                  ending
                      ? 'Ends 3 Jan 2027'
                      : r'Renews 3 Jan 2027 · A$[PRICE]/month',
                  size: 13,
                ),
              ],
            ),
          ),
          ScreenColumn(
            gap: 8,
            children: [
              const SettingsLink('Change plan', '', '/profile/pr-06'),
              const SettingsDemoRow(
                'Restore purchases',
                '',
                'Your demo Plus purchase is already available.',
              ),
              DesignRow(
                title: ending ? 'Keep subscription' : 'Cancel subscription',
                subtitle: 'Keeps Plus until 3 Jan',
                onTap: () async {
                  final action = ending
                      ? 'Keep subscription'
                      : 'Cancel subscription';
                  if (await confirmChatAction(
                        context,
                        action,
                        'Update your demo Plus renewal?',
                        action,
                      ) &&
                      context.mounted) {
                    ref
                            .read(
                              settingsSubscriptionCancelledProvider.notifier,
                            )
                            .state =
                        !ending;
                  }
                },
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Plan ending soon',
        onPressed: () => showChatNotice(
          context,
          'Plan ending soon',
          ending
              ? 'Your demo plan ends on 3 Jan.'
              : 'Your demo subscription renews on 3 Jan.',
        ),
      ),
    );
  }
}
