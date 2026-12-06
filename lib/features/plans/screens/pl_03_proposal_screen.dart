import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/mock/plans_data.dart';
import '../plan_session.dart';

class Pl03ProposalScreen extends ConsumerWidget {
  const Pl03ProposalScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(proposedTimeProvider);
    return PlansPage(
      title: 'Proposal',
      body: ScreenColumn(
        children: [
          const DesignHeading('2 times work for both'),
          ScreenColumn(
            gap: 8,
            children: [
              for (final (index, time) in planTimes.indexed)
                ChatToggle(
                  time.$1,
                  subtitle: '${time.$2} · ${time.$3}',
                  greyOff: true,
                  value: selected == index,
                  onChanged: (_) =>
                      ref.read(proposedTimeProvider.notifier).state = index,
                ),
            ],
          ),
          const DesignCopy(
            'Ava approves next. Then it goes in both calendars with reminders.',
            size: 13,
          ),
        ],
      ),
      footer: AppButton(
        'Plan detail',
        onPressed: () => context.push('/plans/pl-04'),
      ),
    );
  }
}
