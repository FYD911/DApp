import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../communities/community_widgets.dart';
import '../../safety/safety_flow_widgets.dart';
import 'host_event_screens.dart';

Widget hostModeration(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Group moderation',
    action: 'Voice room controls',
    onAction: () => context.push('/host/ht-05'),
    children: [
      const DesignHeading('Group moderation'),
      flowRows([
        flowLink(context, '2 reports', '/safety/sf-04', subtitle: 'Review'),
        flowLink(
          context,
          'Pending members',
          '/communities/cm-13',
          subtitle: '5',
        ),
        flowLink(context, 'Rules', '/host/ht-08', subtitle: '4 rules'),
        form.editableRow('Moderators', 'Mia, Ethan'),
      ]),
    ],
  ),
);

Widget hostVoiceRoom(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Voice room controls',
    action: 'Event changes',
    onAction: () => context.push('/host/ht-06'),
    children: [
      const DesignHeading('Voice room controls'),
      flowRows([
        DesignRow(
          title: 'Liam, 31',
          subtitle: 'Speaker',
          leading: const CommunityInitial('Liam'),
          trailing: DesignCopy(
            form.value('Muted').isEmpty ? 'Mute' : 'Unmute',
            size: 13,
          ),
          onTap: () =>
              form.setValue('Muted', form.value('Muted').isEmpty ? 'Yes' : ''),
        ),
        DesignRow(
          title: 'Omar, 32',
          subtitle: form.value('Invited').isEmpty
              ? 'Raised hand'
              : 'Invited to speak',
          leading: const CommunityInitial('Omar'),
          trailing: DesignCopy(
            form.value('Invited').isEmpty ? 'Invite' : 'Invited',
            size: 13,
          ),
          onTap: () => form.setValue('Invited', 'Yes'),
        ),
      ]),
      DesignRow(
        title: 'End room',
        subtitle: '',
        onTap: () async {
          if (await confirmChatAction(
                context,
                'End room?',
                'Close the local demo voice room.',
                'End',
              ) &&
              context.mounted) {
            context.push('/host/ht-06');
          }
        },
      ),
    ],
  ),
);

Widget hostEventChanges(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Event changes',
    action: 'Organisation profile',
    onAction: () => context.push('/host/ht-09'),
    children: [
      const DesignHeading('Tell attendees'),
      form.field(
        'Message',
        initial: 'Venue moved to Gertrude St, same time.',
        multiline: true,
      ),
      form.editableRow('Send to', '10 attendees'),
    ],
  ),
);

Widget hostPayouts(BuildContext context) => SafetyFlowPage(
  title: 'Payouts',
  action: 'Done',
  onAction: () => context.go('/profile/pr-01'),
  children: [
    const DesignHeading('Payouts'),
    const HostStats([(r'A$[X]', 'next payout'), ('Fri', 'date')]),
    flowRows([
      flowNotice(
        context,
        'Bank account',
        'Demo payout account.',
        subtitle: 'Connected via Stripe',
      ),
      flowNotice(
        context,
        'History',
        'There are no completed demo payouts yet.',
      ),
    ]),
  ],
);

Widget hostGroupSetup(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Group setup and members',
    action: 'Create or edit event',
    onAction: () => context.push('/host/ht-02'),
    children: [
      const DesignHeading('Group setup'),
      form.field('Group name', hint: 'Melbourne Hikers'),
      flowRows([
        form.editableRow('Rules', '4'),
        form.editableRow('Join', 'Approval needed'),
        form.editableRow('Moderators', 'Mia, Ethan'),
      ]),
    ],
  ),
);

Widget hostOrganisation(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Organisation profile',
    action: 'Refund requests',
    onAction: () => context.push('/host/ht-10'),
    children: [
      const DesignHeading('Organisation'),
      form.field('Organisation name', hint: 'Inner North Socials'),
      const FlowTimeline([
        ('Name check', 'Passed'),
        ('Under review', '1 to 2 days'),
        ('Approved', ''),
      ]),
    ],
  ),
);

Widget hostRefunds(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Refund requests',
    action: 'Payouts',
    onAction: () => context.push('/host/ht-07'),
    children: [
      const DesignHeading('Refund requests'),
      DesignRow(
        title: 'Mia, 28',
        subtitle: 'Singles dinner · 10 hours before',
        leading: const CommunityInitial('Mia'),
        trailing: DesignCopy(
          form.value('Outcome').isEmpty ? 'Decide' : form.value('Outcome'),
          size: 13,
          height: 16 / 13,
        ),
        onTap: () async {
          final result = await showDialog<String>(
            context: context,
            builder: (dialog) => SimpleDialog(
              title: const Text('Refund request'),
              children: [
                for (final (label, outcome) in const [
                  ('Approve refund', 'Approved'),
                  ('Decline refund', 'Declined'),
                ])
                  SimpleDialogOption(
                    onPressed: () => Navigator.of(dialog).pop(outcome),
                    child: Text(label),
                  ),
              ],
            ),
          );
          if (result != null && context.mounted)
            form.setValue('Outcome', result);
        },
      ),
      const DesignCopy(
        'Under 24 hours: you decide under your refund rule.',
        size: 13,
      ),
    ],
  ),
);
