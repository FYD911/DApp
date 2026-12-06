import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../communities/community_widgets.dart';
import '../safety_flow_widgets.dart';
import 'sf_01_home_screen.dart';

Widget safetyReport(BuildContext context) => Consumer(
  builder: (context, ref, _) => FlowForm(
    (context, form) => SafetyFlowPage(
      title: 'Report',
      action: 'Block confirm',
      onAction: () async {
        final note = form.value('Tell us more');
        final result = await openDesignSheet(context, 7);
        if (result?.confirmed == true && context.mounted) {
          ref
              .read(safetyReportsProvider.notifier)
              .update(
                (reports) => [
                  ...reports,
                  note.isEmpty ? 'Report submitted' : note,
                ],
              );
          ref
              .read(_blockedProfiles.notifier)
              .update((profiles) => {...profiles, 'Aisha'});
          context.push('/safety/sf-03');
        }
      },
      children: [
        const DesignHeading('Report'),
        form.choices('Reason', const [
          'Fake profile or scam',
          'Harassment',
          'Inappropriate photos',
          'Underage',
          'Something else',
        ]),
        flowRows([
          flowNotice(
            context,
            'Attach messages',
            'The three sample messages are attached to this demo report.',
            subtitle: '3 selected',
          ),
          form.field('Tell us more', multiline: true),
        ]),
      ],
    ),
  ),
);

final _blockedProfiles = StateProvider<Set<String>>(
  (ref) => const {'Sofia', 'Chloe'},
);

Widget safetyBlocked(BuildContext context) => Consumer(
  builder: (context, ref, _) {
    final blocked = ref.watch(_blockedProfiles);
    return SafetyFlowPage(
      title: 'Blocked list',
      action: 'Report closed connection',
      onAction: () => context.push('/safety/sf-09'),
      children: [
        const DesignHeading('Blocked'),
        flowRows([
          for (final (name, age, blockedAt) in const [
            ('Sofia', 25, '2 weeks ago'),
            ('Chloe', 27, 'last month'),
            ('Aisha', 26, 'just now'),
          ])
            if (blocked.contains(name))
              DesignRow(
                title: '$name, $age',
                subtitle: 'Blocked $blockedAt',
                leading: CommunityInitial(name),
                trailing: const DesignCopy(
                  'Unblock',
                  size: 13,
                  height: 16 / 13,
                ),
                onTap: () async {
                  final confirmed = await confirmChatAction(
                    context,
                    'Unblock $name?',
                    'This removes $name from your demo blocked list.',
                    'Unblock',
                  );
                  if (confirmed && context.mounted) {
                    ref
                        .read(_blockedProfiles.notifier)
                        .update((names) => {...names}..remove(name));
                  }
                },
              ),
          if (blocked.isEmpty) const DesignCopy('Your blocked list is empty.'),
        ]),
      ],
    );
  },
);

Widget safetyReportStatus(BuildContext context) => Consumer(
  builder: (context, ref, _) {
    final reports = ref.watch(safetyReportsProvider);
    return SafetyFlowPage(
      title: 'Report status and appeals',
      action: 'Content removed',
      onAction: () => context.push('/safety/sf-16'),
      children: [
        const DesignHeading('Report #1042'),
        const FlowTimeline([
          ('Submitted', '28 Nov'),
          ('In review', 'A person is looking'),
          ('Decision', ''),
        ]),
        const DesignCopy(
          'You will get a notification when it changes.',
          size: 13,
        ),
        for (final note in reports) DesignPanel(child: DesignCopy(note)),
      ],
    );
  },
);

Widget safetyContacts(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Trusted contacts',
    band: true,
    action: 'Trusted contact picker',
    onAction: () async {
      final result = await openDesignSheet(context, 17);
      if (context.mounted && result?.confirmed == true)
        context.push('/plans/pl-12');
    },
    children: [
      const DesignHeading('Trusted contacts'),
      flowRows([
        form.editableRow('Mum', '+61 4… · Share my date'),
        form.editableRow('Mia', '+61 4…'),
        form.editableRow('Add a contact', ''),
        if (form.value('Add a contact').trim().isNotEmpty)
          DesignRow(
            title: form.value('Add a contact').trim(),
            subtitle: 'Demo contact',
          ),
      ]),
    ],
  ),
);

Widget safetyReverification(BuildContext context) => SafetyFlowPage(
  title: 'Re-verification',
  action: 'Show: Account suspended',
  onAction: () => context.push('/safety/sf-07'),
  children: const [
    FlowStatusHero(
      icon: 'safety-camera',
      title: 'Please check again',
      detail:
          'Your photos changed a lot. Take a quick selfie to keep your badge.',
    ),
  ],
);

Widget safetyAccountLimits(BuildContext context) => SafetyFlowPage(
  title: 'Account limits',
  action: 'Done',
  onAction: () => context.go('/profile/pr-01'),
  children: [
    const FlowStatusHero(
      icon: 'flow-lock',
      title: 'Your account is limited',
      detail: 'You can not send likes for 7 days because of 3 reports.',
    ),
    flowRows([
      flowLink(context, 'What happened', '/safety/sf-14'),
      flowLink(
        context,
        'Appeal',
        '/safety/sf-04',
        subtitle: 'One appeal per decision',
      ),
    ]),
  ],
);

Widget safetyHelp(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Help and support',
    action: 'Support chat',
    onAction: () => context.push('/safety/sf-17'),
    children: [
      form.field(
        'Search help',
        hint: 'refund',
        onSubmitted: (_) => context.push('/safety/sf-17'),
      ),
      flowRows([
        flowLink(context, 'Billing and refunds', '/safety/sf-17'),
        flowLink(context, 'Account and login', '/settings/st-14'),
        flowLink(context, 'Safety', '/safety/sf-01'),
        flowLink(
          context,
          'Chat with support',
          '/safety/sf-17',
          subtitle: 'AI first, a person if needed',
        ),
      ]),
    ],
  ),
);

Widget safetyClosedConnection(BuildContext context) => SafetyFlowPage(
  title: 'Report closed connection',
  action: 'Hidden message, tap to view',
  onAction: () async {
    final reveal = await openDesignSheet(context, 33);
    if (!context.mounted || reveal?.confirmed != true) return;
    final decision = await openDesignSheet(context, 34);
    if (!context.mounted || decision?.confirmed != true) return;
    if (decision?.choice == 'Unmatch and report') {
      context.push('/safety/sf-02');
    } else {
      await openDesignSheet(context, 32);
    }
  },
  children: [
    const DesignHeading('Report after unmatch'),
    const DesignCopy(
      'You can still report someone you are no longer matched with.',
    ),
    DesignRow(
      title: 'Aisha, 26',
      subtitle: 'Unmatched 4 days ago',
      leading: const CommunityInitial('Aisha'),
      trailing: const DesignCopy('Report', size: 13, height: 16 / 13),
      onTap: () => context.push('/safety/sf-02'),
    ),
  ],
);

Widget safetyFaceData(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Biometric data',
    action: 'Done',
    onAction: () => context.go('/profile/pr-01'),
    children: [
      const DesignHeading('Face data'),
      DesignPanel(
        child: DesignCopy(
          form.value('Face data') == 'Deleted'
              ? 'No face template is stored in this demo.'
              : 'Stored: face template from your liveness check on 1 Dec.',
        ),
      ),
      if (form.value('Face data') != 'Deleted')
        DesignRow(
          title: 'Delete my face data',
          subtitle: 'You will need to verify again',
          onTap: () async {
            if (await confirmChatAction(
                  context,
                  'Delete face data?',
                  'You will need to verify again.',
                  'Delete',
                ) &&
                context.mounted) {
              form.setValue('Face data', 'Deleted');
            }
          },
        ),
    ],
  ),
);

Widget safetyQuiz(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Safety quiz',
    action: 'Emergency partner',
    onAction: () => context.push('/safety/sf-12'),
    children: [
      const DesignProgress(
        'Safety quiz',
        '3 of 5',
        .6,
        labelHeight: 16 / 13,
        solidBar: true,
      ),
      const DesignHeading('Your match asks for money for a flight. You…'),
      form.choices('Answer', const [
        'Send it, they seem nice',
        'Report and stop chatting',
      ], selected: 1),
    ],
  ),
);
