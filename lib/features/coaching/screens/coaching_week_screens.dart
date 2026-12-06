import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../../safety/safety_flow_widgets.dart';

const coachingHome = '/coaching/co-01';

Widget coachingHub(BuildContext context) => DiscoverPage(
  title: 'Coaching',
  topLevel: true,
  headerTopPadding: 17,
  body: ScreenColumn(
    children: [
      DesignPanel(
        strong: true,
        child: ScreenColumn(
          gap: 10,
          children: [
            const Text(
              'Week 2 of 8 · Dating',
              style: TextStyle(
                fontSize: 13,
                height: 16 / 13,
                fontWeight: FontWeight.w700,
                color: designPink,
              ),
            ),
            const Text(
              'Connect Better',
              style: TextStyle(
                fontSize: 22,
                height: 28 / 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const CoachingBar(.33),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => context.push('/coaching/co-02'),
              child: const Text(
                'Continue week',
                semanticsLabel: 'Continue week',
                style: TextStyle(
                  fontSize: 16,
                  height: 21 / 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          DesignPill(
            'Upcoming',
            selected: true,
            accentSelection: false,
            onPressed: () => context.push('/coaching/co-02'),
          ),
          DesignPill(
            'Completed',
            onPressed: () => context.push('/coaching/co-10'),
          ),
          DesignPill('Badges', onPressed: () => context.push('/profile/pr-17')),
        ],
      ),
      flowRows([
        flowLink(
          context,
          'Connection Blueprint',
          '/coaching/co-11',
          subtitle: 'Your strengths and watch-outs',
        ),
        flowLink(
          context,
          'Weekly insights',
          '/coaching/co-12',
          subtitle: '3 new',
        ),
        flowLink(
          context,
          'Expert guides',
          '/coaching/co-15',
          subtitle: 'Short tips and videos',
        ),
      ]),
    ],
  ),
);

class CoachingBar extends StatelessWidget {
  const CoachingBar(this.fraction, {super.key});
  final double fraction;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(4),
    child: LinearProgressIndicator(
      value: fraction,
      minHeight: 8,
      backgroundColor: AppColors.surface,
      color: AppColors.hot,
    ),
  );
}

Widget coachingRoadmap(BuildContext context) => SafetyFlowPage(
  title: 'Week roadmap',
  action: 'Task locked',
  onAction: () async {
    if (await confirmChatAction(
          context,
          'Task locked',
          'Complete the values and skills activities first.',
          'Continue',
        ) &&
        context.mounted) {
      context.push('/coaching/co-03');
    }
  },
  children: const [
    DesignProgress(
      'Week 2',
      '1 of 3',
      1 / 3,
      labelHeight: 16 / 13,
      solidBar: true,
    ),
    FlowTimeline([
      ('Know Yourself', 'Values quiz · done'),
      ('Connect Better', 'Skill cards · 3 min'),
      ('Take Action', 'Send a value question'),
    ]),
  ],
);

class CoachingValues extends StatefulWidget {
  const CoachingValues({super.key});

  @override
  State<CoachingValues> createState() => _CoachingValuesState();
}

class _CoachingValuesState extends State<CoachingValues> {
  final _selected = {'Honesty'};

  @override
  Widget build(BuildContext context) => SafetyFlowPage(
    title: 'Values and strengths picker',
    action: 'Coaching quiz',
    onAction: () {
      if (_selected.length == 3) {
        context.push('/coaching/co-04');
      } else {
        showChatNotice(
          context,
          'Pick three values',
          'Choose three values to continue.',
        );
      }
    },
    children: [
      const DesignHeading('Pick your top 3 values'),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final value in const [
            'Honesty',
            'Family',
            'Faith',
            'Adventure',
            'Kindness',
            'Growth',
            'Humour',
          ])
            DesignPill(
              value,
              selected: _selected.contains(value),
              accentSelection: false,
              onPressed: () {
                setState(() {
                  if (!_selected.remove(value) && _selected.length < 3)
                    _selected.add(value);
                });
              },
            ),
        ],
      ),
      DesignCopy('${_selected.length} of 3 picked', size: 13),
    ],
  );
}

Widget coachingQuiz(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Coaching quiz',
    action: 'Reflection',
    onAction: () => context.push('/coaching/co-05'),
    children: [
      const DesignProgress(
        'Trust quiz',
        '3 of 6',
        .5,
        labelHeight: 16 / 13,
        solidBar: true,
      ),
      const DesignHeading('Your match cancels the date last minute. You…'),
      form.choices('Answer', const [
        'Ask kindly what happened',
        'Wait for them to explain',
        'Unmatch',
      ]),
    ],
  ),
);

Widget coachingReflection(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Reflection',
    action: 'Skill card deck',
    onAction: () => context.push('/coaching/co-06'),
    children: [
      const DesignHeading('Reflection'),
      const DesignCopy('When did you feel truly heard by someone?'),
      form.field(
        'Your answer',
        initial: 'When my sister sat with me after…',
        multiline: true,
      ),
      const DesignCopy(
        'Only you see this. It shapes your Blueprint.',
        size: 13,
      ),
    ],
  ),
);

class CoachingSkillCard extends StatelessWidget {
  const CoachingSkillCard({required this.reader, super.key});
  final bool reader;

  @override
  Widget build(BuildContext context) => DesignPanel(
    strong: !reader,
    bordered: false,
    padding: const EdgeInsets.all(24),
    child: SizedBox(
      height: reader ? 392 : 372,
      child: reader
          ? const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 14,
              children: [
                Text(
                  'Saved card',
                  style: TextStyle(
                    fontSize: 16,
                    height: 21 / 16,
                    fontWeight: FontWeight.w700,
                    color: designPink,
                  ),
                ),
                Text(
                  'Ask about feelings, not just facts.',
                  style: TextStyle(
                    fontSize: 26,
                    height: 33 / 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            )
          : const Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Card 2 of 5',
                  style: TextStyle(
                    fontSize: 16,
                    height: 21 / 16,
                    fontWeight: FontWeight.w700,
                    color: designPink,
                  ),
                ),
                Text(
                  'Ask about feelings, not just facts.',
                  style: TextStyle(
                    fontSize: 26,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Try: What did that trip mean to you?',
                  style: TextStyle(fontSize: 16, height: 1.55),
                ),
              ],
            ),
    ),
  );
}

Widget coachingSkillDeck(BuildContext context) => SafetyFlowPage(
  title: 'Skill card deck',
  action: 'Action task tracker',
  onAction: () => context.push('/coaching/co-07'),
  children: const [CoachingSkillCard(reader: false)],
);

Widget coachingTasks(BuildContext context) => SafetyFlowPage(
  title: 'Action task tracker',
  action: 'Conversation prompts',
  onAction: () => context.push('/coaching/co-08'),
  children: [
    const DesignHeading('Take Action'),
    flowRows([
      for (final (label, progress, target) in const [
        ('Send a first message', 1, 1),
        ('Exchange 10 messages', 6, 10),
      ])
        DesignPanel(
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
              DesignProgress(
                '',
                '$progress of $target',
                progress / target,
                headerGap: 6,
                labelHeight: 16 / 13,
                solidBar: true,
              ),
            ],
          ),
        ),
    ]),
    const DesignCopy('Counted on our server, per match.', size: 13),
  ],
);

Widget coachingPrompts(BuildContext context) {
  const prompts = [
    'What does a good weekend look like for your family?',
    'What is one thing you would never compromise on?',
  ];
  return SafetyFlowPage(
    title: 'Conversation prompts',
    action: 'Repair phrases',
    onAction: () => context.push('/coaching/co-09'),
    children: [
      const DesignHeading('Value questions'),
      flowRows([
        for (final prompt in prompts)
          DesignPanel(
            child: Text(
              prompt,
              style: const TextStyle(fontSize: 15, height: 1.55),
            ),
          ),
      ]),
      DesignRow(
        title: 'Copy and go to chat',
        subtitle: '',
        onTap: () async {
          await Clipboard.setData(
            const ClipboardData(
              text: 'What does a good weekend look like for your family?',
            ),
          );
          if (context.mounted) context.push('/chats/ch-02');
        },
      ),
    ],
  );
}
