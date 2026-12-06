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
      title: 'Plan detail',
      body: ScreenColumn(
        children: [
          PlanPerson(
            '${time.$3} with Ava',
            'Confirmed by both',
            initial: 'A',
            size: 52,
          ),
          ScreenColumn(
            gap: 8,
            children: [
              DesignRow(
                title: time.$1,
                subtitle: 'Added to calendar',
                icon: 'birth-calendar',
                onTap: () => showChatNotice(
                  context,
                  'Added to calendar',
                  '${time.$1} · ${time.$2}',
                ),
              ),
              DesignRow(
                title: time.$2,
                subtitle: time.$4,
                icon: 'discover-distance',
                onTap: () => showChatNotice(context, time.$2, time.$4),
              ),
              DesignRow(
                title: 'Reminders',
                subtitle: '24 h and 2 h before',
                icon: 'waitlist-calendar',
                onTap: () => showChatNotice(
                  context,
                  'Reminders',
                  'This plan has reminders 24 h and 2 h before.',
                ),
              ),
              DesignRow(
                title: 'Share my date',
                subtitle: 'With Mum',
                icon: 'recovery-phone',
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
            primary: false,
            outlined: true,
            onPressed: () => context.push('/plans/pl-02'),
          ),
        ],
      ),
    );
  }
}
