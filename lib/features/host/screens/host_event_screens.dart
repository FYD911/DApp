import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../communities/community_widgets.dart';
import '../../safety/safety_flow_widgets.dart';

Widget hostDashboard(BuildContext context) => SafetyFlowPage(
  title: 'Host dashboard',
  action: 'Group setup and members',
  onAction: () => context.push('/host/ht-08'),
  children: [
    const HostStats([
      ('3', 'groups'),
      ('2', 'events'),
      (r'A$[X]', 'this month'),
    ]),
    flowRows([
      flowLink(
        context,
        'Melbourne Hikers',
        '/host/ht-04',
        subtitle: '2.4k members',
      ),
      flowLink(
        context,
        'Saturday bouldering',
        '/host/ht-03',
        subtitle: '4 of 6 going',
      ),
      flowLink(
        context,
        'Singles dinner, Fitzroy',
        '/host/ht-02',
        subtitle: '6 seats left',
      ),
    ]),
  ],
);

Widget hostEditEvent(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Create or edit event',
    action: 'Check-in and rounds',
    onAction: () => context.push('/host/ht-03'),
    children: [
      const DesignHeading('New event'),
      form.field('Name', hint: 'Singles dinner, Fitzroy'),
      form.field('Venue', hint: 'Smith St'),
      form.field('Capacity', hint: '12', keyboard: TextInputType.number),
      form.field(
        r'Price (A$)',
        hint: '[PRICE]',
        keyboard: const TextInputType.numberWithOptions(decimal: true),
      ),
      form.editableRow('Refund rule', 'Automatic until 24 h before'),
    ],
  ),
);

Widget hostCheckIn(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Check-in and rounds',
    action: 'Group moderation',
    onAction: () => context.push('/host/ht-04'),
    children: [
      const DesignHeading('Tonight: check-in'),
      const HostStats([('10', 'checked in'), ('2', 'to come')]),
      DesignRow(
        title: 'Start round 1',
        subtitle: form.value('Round').isEmpty
            ? '6 pairs ready'
            : 'Round in progress',
        onTap: () async {
          if (await confirmChatAction(
                context,
                'Start round 1?',
                'Six demo pairs are ready.',
                'Start',
              ) &&
              context.mounted) {
            form.setValue('Round', 'Started');
          }
        },
      ),
      const ScreenColumn(
        gap: 8,
        children: [
          DesignRow(
            title: 'Liam, 31',
            subtitle: 'Checked in',
            leading: CommunityInitial('Liam'),
          ),
          DesignRow(
            title: 'Noah, 30',
            subtitle: 'Checked in',
            leading: CommunityInitial('Noah'),
          ),
        ],
      ),
    ],
  ),
);

class HostStats extends StatelessWidget {
  const HostStats(this.stats, {super.key});
  final List<(String, String)> stats;

  @override
  Widget build(BuildContext context) => Row(
    spacing: 8,
    children: [
      for (final (value, label) in stats)
        Expanded(
          child: DesignPanel(
            bordered: false,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            child: ScreenColumn(
              gap: 0,
              children: [
                Text(
                  value,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    height: 30 / 24,
                    fontWeight: FontWeight.w800,
                    color: AppColors.hot,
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
  );
}
