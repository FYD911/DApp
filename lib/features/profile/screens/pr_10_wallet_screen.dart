import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr10WalletScreen extends ConsumerWidget {
  const Pr10WalletScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final credits = ref.watch(profileCreditsProvider);
    final auto = ref.watch(profileAutoTopUpProvider);
    return ProfilePage(
      stackedFooter: true,
      title: 'Wallet',
      body: ScreenColumn(
        children: [
          Row(
            spacing: 8,
            children: [
              for (final (count, label) in [
                (credits, 'credits'),
                (2, 'boosts'),
                (3, 'Roses'),
              ])
                Expanded(
                  child: DesignPanel(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 13,
                    ),
                    child: ScreenColumn(
                      gap: 0,
                      children: [
                        Text(
                          '$count',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            height: 30 / 24,
                            color: AppColors.hot,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        DesignCopy(
                          label,
                          size: 12,
                          height: 15 / 12,
                          align: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          ScreenColumn(
            gap: 8,
            children: [
              DesignRow(
                title: 'Buy credits',
                subtitle: '',
                onTap: () async {
                  if (await confirmChatAction(
                        context,
                        'Buy credits',
                        'Add 20 demo credits to your wallet?',
                        'Add demo credits',
                      ) &&
                      context.mounted) {
                    ref
                        .read(profileCreditsProvider.notifier)
                        .update((value) => value + 20);
                  }
                },
              ),
              ChatToggle(
                'Auto top-up',
                subtitle: 'Off by default',
                value: auto,
                onChanged: (value) =>
                    ref.read(profileAutoTopUpProvider.notifier).state = value,
              ),
              DesignRow(
                title: 'History',
                subtitle: '',
                onTap: () => showChatNotice(
                  context,
                  'Wallet history',
                  'Demo balance: $credits credits.',
                ),
              ),
            ],
          ),
        ],
      ),
      footer: ScreenColumn(
        gap: 8,
        children: [
          AppButton(
            'Boost status and results',
            onPressed: () => context.push('/discover/ds-15'),
          ),
          AppButton(
            'Auto top-up offer',
            minHeight: 52,
            primary: false,
            outlined: true,
            onPressed: () async {
              final result = await openDesignSheet(context, 38);
              if (context.mounted && result?.confirmed == true) {
                ref.read(profileAutoTopUpProvider.notifier).state = true;
              }
            },
          ),
        ],
      ),
    );
  }
}
