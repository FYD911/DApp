import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../safety/safety_flow_widgets.dart';
import 'coaching_week_screens.dart';

const _repairPhrases = [
  '"I think I came across wrong. Can I try again?"',
  '"I need a moment, but I want to keep talking."',
];

Widget coachingRepair(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Repair phrases',
    action: 'Week complete',
    onAction: () => context.push('/coaching/co-10'),
    children: [
      const DesignHeading('Repair phrases'),
      flowRows([for (final phrase in _repairPhrases) _CopyPanel(phrase)]),
      Wrap(
        spacing: 8,
        children: [
          DesignPill(
            form.value('Saved').isEmpty ? 'Save' : 'Saved',
            onPressed: () => form.setValue('Saved', 'Yes'),
          ),
          DesignPill(
            'Copy',
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(text: _repairPhrases.join('\n')),
              );
              if (context.mounted)
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Phrases copied')));
            },
          ),
        ],
      ),
    ],
  ),
);

Widget coachingComplete(BuildContext context) => SafetyFlowPage(
  title: 'Week complete',
  action: 'Done',
  onAction: () => context.go(coachingHome),
  children: [
    const FlowStatusHero(
      icon: 'coaching-star',
      title: 'Week 2 complete',
      detail: 'Badge: Good Listener',
    ),
    const _CopyPanel(
      'Insight: you ask great follow-up questions.',
      strong: true,
    ),
    DesignRow(
      title: 'Share my result',
      subtitle: '',
      onTap: () async {
        final result = await openDesignSheet(context, 56);
        if (result?.confirmed == true) {
          await Clipboard.setData(
            const ClipboardData(text: 'Week 2 complete · Good Listener'),
          );
        }
      },
    ),
  ],
);

Widget coachingBlueprint(BuildContext context) => SafetyFlowPage(
  title: 'Connection Blueprint',
  action: 'Skill card reader',
  onAction: () => context.push('/coaching/co-13'),
  children: [
    const DesignPanel(
      strong: true,
      child: ScreenColumn(
        gap: 10,
        children: [
          Text(
            'Your Blueprint',
            style: TextStyle(
              color: designPink,
              fontSize: 13,
              height: 16 / 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            'The Steady Heart',
            style: TextStyle(
              fontSize: 24,
              height: 30 / 24,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    ),
    flowRows([
      flowNotice(
        context,
        'Strengths',
        'Bring patience and warmth to your next conversation.',
        subtitle: 'Loyal, patient, warm',
      ),
      flowNotice(
        context,
        'Watch-outs',
        'Try sharing one small personal detail at a time.',
        subtitle: 'Slow to share',
      ),
      flowNotice(
        context,
        'Green flags you look for',
        'Honesty, curiosity, warmth and reliability.',
        subtitle: '4',
      ),
      flowLink(context, 'First-date playbook', '/coaching/co-15'),
    ]),
  ],
);

class CoachingWeeklyInsights extends StatefulWidget {
  const CoachingWeeklyInsights({super.key});

  @override
  State<CoachingWeeklyInsights> createState() => _CoachingWeeklyInsightsState();
}

class _CoachingWeeklyInsightsState extends State<CoachingWeeklyInsights> {
  bool _weekTwo = true;

  @override
  Widget build(BuildContext context) => SafetyFlowPage(
    title: 'Weekly insights',
    action: 'Weekly nudge',
    onAction: () => context.push('/coaching/co-14'),
    children: [
      Wrap(
        spacing: 8,
        children: [
          DesignPill(
            'Week 1',
            selected: !_weekTwo,
            accentSelection: false,
            onPressed: () => setState(() => _weekTwo = false),
          ),
          DesignPill(
            'Week 2',
            selected: _weekTwo,
            accentSelection: false,
            onPressed: () => setState(() => _weekTwo = true),
          ),
        ],
      ),
      if (_weekTwo)
        flowRows(const [
          _CopyPanel('You reply faster to people who ask questions.'),
          _CopyPanel('Your best chats start with a shared interest.'),
        ])
      else
        const _CopyPanel(
          'You chose values that matter in your next relationship.',
        ),
    ],
  );
}

Widget coachingSkillReader(BuildContext context) => SafetyFlowPage(
  title: 'Skill card reader',
  action: 'Weekly insights',
  onAction: () => context.push('/coaching/co-12'),
  children: const [CoachingSkillCard(reader: true)],
);

Widget coachingNudge(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Weekly nudge',
    action: 'Expert guides',
    onAction: () => context.push('/coaching/co-15'),
    children: [
      const FlowStatusHero(
        icon: 'plan-bell',
        title: 'This week',
        detailSize: 17,
        detail: 'Ask one match what their family means to them.',
      ),
      DesignRow(
        title: 'Remind me Friday',
        subtitle: '',
        trailing: form.value('Reminder').isEmpty
            ? null
            : const DesignIcon('plan-check', 18),
        onTap: () => form.setValue('Reminder', 'Friday'),
      ),
    ],
  ),
);

Widget coachingGuides(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Expert guides',
    action: 'Coaching tip card in chats',
    onAction: () => context.push('/chats/ch-02'),
    children: [
      const DesignHeading('Expert guides'),
      flowRows([
        for (final (label, detail, text) in const [
          (
            'First date nerves',
            '3 tips · 2 min read',
            'Choose a familiar place, keep the first date short, and leave space for pauses.',
          ),
          (
            'Video: ending things kindly',
            'Dr. Nadia, psychologist · 1:30',
            'Be clear, acknowledge their time and wish them well.',
          ),
        ])
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => showChatNotice(context, label, text),
            child: DesignPanel(
              child: ScreenColumn(
                gap: 10,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 21 / 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  DesignCopy(detail, size: 13),
                ],
              ),
            ),
          ),
      ]),
      const DesignCopy('Was this helpful?'),
      form.pills('Helpful', const ['Yes', 'No'], accentSelection: false),
    ],
  ),
);

class _CopyPanel extends StatelessWidget {
  const _CopyPanel(this.copy, {this.strong = false});
  final String copy;
  final bool strong;

  @override
  Widget build(BuildContext context) => DesignPanel(
    strong: strong,
    child: Text(copy, style: const TextStyle(fontSize: 15, height: 1.55)),
  );
}
