import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../../profile/profile_session.dart';
import '../../helper/screens/helper_screens.dart';
import '../../safety/safety_flow_widgets.dart';

Widget marriagePreferences(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Marriage preferences',
    band: true,
    action: 'Done',
    onAction: () => context.go('/profile/pr-01'),
    children: [
      const DesignHeading('Marriage preferences'),
      flowRows([
        for (final (label, detail, priority) in const [
          ('Age', '28 to 36', 'Strict'),
          ('Faith', 'Muslim', 'Strict'),
          ('Practice', 'Prays regularly', 'Flexible'),
          ('Location', 'Australia', 'Flexible'),
          ('Wants children', 'Yes', 'Strict'),
        ])
          form.editableRow(
            label,
            detail,
            trailing: DesignCopy(priority, size: 13, height: 16 / 13),
          ),
        form.toggle(
          'Incognito',
          subtitle: 'Only people you like see you',
          enabled: true,
        ),
      ]),
    ],
  ),
);

Widget marriageHelperInvite(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Profile helper invite',
    band: true,
    action: 'Helper invite',
    onAction: () async {
      if (await confirmChatAction(
            context,
            'Helper invite',
            'Preview the suggestions from your demo profile helper.',
            'Continue',
          ) &&
          context.mounted) {
        context.push('/helper/hp-01');
      }
    },
    children: [
      const DesignHeading('Invite a profile helper'),
      const DesignCopy(
        'A family member or friend can suggest edits. They never post for you.',
      ),
      form.field('Their phone', hint: '+61 4…', keyboard: TextInputType.phone),
      form.editableRow('Fields they can see', 'About me, Family'),
      form.editableRow('Access ends', 'In 14 days'),
    ],
  ),
);

Widget marriageSuggestions(BuildContext context) => Consumer(
  builder: (context, ref, _) => FlowForm(
    (context, form) => SafetyFlowPage(
      title: 'Helper suggestions',
      band: true,
      action: 'Done',
      onAction: () => context.go('/profile/pr-01'),
      children: [
        const DesignHeading('Suggestions from Mum'),
        flowRows([
          for (final MapEntry(key: label, value: suggestion)
              in ref.watch(helperSuggestionsProvider).entries)
            DesignPanel(
              child: ScreenColumn(
                gap: 10,
                children: [
                  DesignCopy(
                    label,
                    size: 13,
                    height: 16 / 13,
                    weight: FontWeight.w700,
                  ),
                  Text(
                    suggestion,
                    style: const TextStyle(fontSize: 15, height: 1.55),
                  ),
                  if (form.value(label).isEmpty)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        DesignPill(
                          'Accept',
                          primary: true,
                          onPressed: () {
                            ref
                                .read(profileTextProvider.notifier)
                                .update(
                                  (values) => {
                                    ...values,
                                    'Marriage:$label': suggestion,
                                  },
                                );
                            form.setValue(label, 'Accepted');
                          },
                        ),
                        DesignPill(
                          'Reject',
                          fill: AppColors.maroon,
                          onPressed: () => form.setValue(label, 'Rejected'),
                        ),
                      ],
                    )
                  else
                    SizedBox(
                      height: 34,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: DesignCopy(form.value(label), size: 13),
                      ),
                    ),
                ],
              ),
            ),
        ]),
      ],
    ),
  ),
);

Widget marriageShortlist(BuildContext context) => SafetyFlowPage(
  title: 'Shortlist',
  band: true,
  action: 'Family call',
  onAction: () => context.push('/marriage/mr-09'),
  children: [
    const DesignHeading('My shortlist'),
    const ScreenColumn(
      gap: 8,
      children: [
        DesignRow(
          title: 'Liam, 31',
          subtitle: 'Ali · software engineer',
          leading: DiscoverInitial(
            'L',
            gradient: LinearGradient(
              begin: Alignment(-.36, -1),
              end: Alignment(.36, 1),
              colors: [Color(0xff79b8d8), Color(0xff3e57a3)],
            ),
          ),
        ),
        DesignRow(
          title: 'Omar, 32',
          subtitle: 'Hamza · pharmacist',
          leading: DiscoverInitial(
            'O',
            gradient: LinearGradient(
              begin: Alignment(-.36, -1),
              end: Alignment(.36, 1),
              colors: [Color(0xffe1b270), Color(0xffaeae32)],
            ),
          ),
        ),
      ],
    ),
    flowLink(
      context,
      'Share with Mum',
      '/marriage/mr-04',
      subtitle: 'She sees first name, age, work',
    ),
  ],
);

Widget marriageFamilyCall(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Family call',
    band: true,
    action: 'Done',
    onAction: () => context.go('/profile/pr-01'),
    children: [
      const DesignHeading('Family call'),
      const DesignCopy('Both families agree before it is booked.'),
      form.choices('Call time', const ['Sun 8 Dec, 4 pm', 'Sun 8 Dec, 7 pm']),
      const FlowTimeline([
        ('You proposed', ''),
        ("Ali's family agrees", ''),
        ('Call booked', ''),
      ]),
    ],
  ),
);

Widget marriageChaperone(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Chaperone approval',
    band: true,
    action: 'Chaperone request received',
    onAction: () async {
      if (await confirmChatAction(
            context,
            'Chaperone request received',
            'Open the read-only preview. Ali must agree before guest access starts.',
            'Open preview',
          ) &&
          context.mounted) {
        context.push('/family/fg-03');
      }
    },
    children: [
      const DesignHeading('Chaperone'),
      form.field('Who', hint: 'Rubina (Mum)'),
      form.pills('Permission', const ['Read only', 'Read and comment']),
      form.editableRow('How long', '14 days'),
      const DesignCopy('Ali must agree too.', size: 13),
    ],
  ),
);

Widget marriageTimedReveal(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Timed photo reveal',
    band: true,
    action: 'Done',
    onAction: () => context.go('/profile/pr-01'),
    children: [
      const FlowStatusHero(
        icon: 'flow-lock',
        title: 'Timed photo reveal',
        detail: 'Your photos unblur for each other at the same time.',
      ),
      Row(
        spacing: 8,
        children: [
          for (final (label, status) in const [
            ('You', 'ready'),
            ('Ali', 'waiting'),
          ])
            Expanded(
              child: DesignPanel(
                strong: true,
                bordered: false,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 14,
                ),
                child: ScreenColumn(
                  gap: 0,
                  children: [
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        height: 30 / 24,
                        color: AppColors.hot,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    DesignCopy(
                      status,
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
      form.editableRow('Reveal for', '24 hours, then blur again'),
    ],
  ),
);
