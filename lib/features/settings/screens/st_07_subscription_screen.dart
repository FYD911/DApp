import 'package:go_router/go_router.dart';
import '../../sheets/sheet_navigation.dart';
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
              DesignRow(
                title: 'Change plan',
                subtitle: '',
                onTap: () async {
                  final result = await openDesignSheet(context, 39);
                  if (context.mounted && result?.confirmed == true)
                    context.push('/profile/pr-06');
                },
              ),
              const SettingsDemoRow(
                'Restore purchases',
                '',
                'Your demo Plus purchase is already available.',
              ),
              DesignRow(
                title: ending ? 'Keep subscription' : 'Cancel subscription',
                subtitle: 'Keeps Plus until 3 Jan',
                onTap: () async {
                  if (ending) {
                    ref
                            .read(
                              settingsSubscriptionCancelledProvider.notifier,
                            )
                            .state =
                        false;
                    return;
                  }
                  final result = await openDesignSheet(context, 40);
                  if (context.mounted && result?.action == 1) {
                    ref
                            .read(
                              settingsSubscriptionCancelledProvider.notifier,
                            )
                            .state =
                        true;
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
