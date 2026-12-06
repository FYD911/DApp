import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/mock/plans_data.dart';
import '../plan_session.dart';

class Pl04DetailScreen extends ConsumerWidget {
  const Pl04DetailScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final time = planTimes[ref.watch(proposedTimeProvider)];
    return PlansPage(
      stackedFooter: true,
      title: 'Plan detail',
      body: ScreenColumn(
        children: [
          DesignPanel(
            strong: true,
            child: PlanPerson(
              '${time.$3} with Ava',
              'Confirmed by both',
              initial: 'A',
              size: 52,
              accentDetail: true,
            ),
          ),
          ScreenColumn(
            gap: 8,
            children: [
              DesignRow(
                minHeight: 62,
                title: ref.watch(rescheduledSlotProvider) ?? time.$1,
                subtitle: 'Added to calendar',
                icon: 'birth-calendar',
                onTap: () => showChatNotice(
                  context,
                  'Added to calendar',
                  '${time.$1} · ${time.$2}',
                ),
              ),
              DesignRow(
                minHeight: 62,
                title: time.$2,
                subtitle: time.$4,
                icon: 'plan-pin',
                onTap: () => showChatNotice(context, time.$2, time.$4),
              ),
              DesignRow(
                minHeight: 62,
                title: 'Reminders',
                subtitle: '24 h and 2 h before',
                icon: 'plan-bell',
                onTap: () => showChatNotice(
                  context,
                  'Reminders',
                  'This plan has reminders 24 h and 2 h before.',
                ),
              ),
              DesignRow(
                minHeight: 62,
                title: 'Share my date',
                subtitle: 'With Mum',
                icon: 'rules-safe',
                onTap: () => context.push('/plans/pl-12'),
              ),
            ],
          ),
        ],
      ),
      footer: ScreenColumn(
        gap: 8,
        children: [
          AppButton('Plans home', onPressed: () => context.go(plansHome)),
          AppButton(
            'Reschedule picker',
            minHeight: 52,
            primary: false,
            outlined: true,
            onPressed: () async {
              final result = await openDesignSheet(context, 15);
              if (!context.mounted || result == null) return;
              if (result.action == 1) {
                final cancellation = await openDesignSheet(context, 14);
                if (context.mounted && cancellation?.confirmed == true) {
                  context.push('/plans/pl-05');
                }
              } else if (result.confirmed) {
                ref.read(rescheduledSlotProvider.notifier).state =
                    result.choice;
                showChatNotice(
                  context,
                  'New time sent',
                  'Ava can confirm the new time in this demo.',
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
