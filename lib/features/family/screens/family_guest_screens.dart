import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../../safety/safety_flow_widgets.dart';

Widget familyGuestInvite(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Guest invite',
    band: true,
    action: 'Family introduction',
    onAction: () => context.push('/family/fg-02'),
    children: [
      const FlowStatusHero(
        icon: 'family-guest',
        title: 'Zara invited you',
        detail: 'You can see one introduction and her shortlist until 20 Dec.',
      ),
      form.field('Your phone', hint: '+61 4…', keyboard: TextInputType.phone),
    ],
  ),
);

Widget familyIntroduction(BuildContext context) => Consumer(
  builder: (context, ref, _) => SafetyFlowPage(
    title: 'Family introduction',
    band: true,
    action: 'Shortlist',
    onAction: () => context.push('/marriage/mr-08'),
    children: [
      ProfilePhoto(
        profile: ref.watch(mockRepositoryProvider).discoverProfile('person-2'),
        height: 300,
        background: const LinearGradient(
          begin: Alignment(-.31, -1),
          end: Alignment(.31, 1),
          colors: [Color(0xff90c5df), Color(0xff415baa)],
        ),
        portraitOpacity: .55,
        portraitColor: const Color(0xffe5edf0),
        overlay: const Positioned(
          left: 16,
          bottom: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Liam, 31',
                style: TextStyle(
                  fontSize: 26,
                  height: 33 / 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                'Introduction shared by Zara',
                style: TextStyle(fontSize: 13, height: 16 / 13),
              ),
            ],
          ),
        ),
      ),
      const ScreenColumn(
        gap: 8,
        children: [
          DesignRow(title: 'Work', subtitle: 'Software engineer'),
          DesignRow(title: 'Family', subtitle: 'Parents in Melbourne'),
        ],
      ),
      const DesignCopy('You can not message Ali directly.', size: 13),
    ],
  ),
);

Widget familyChaperoneView(BuildContext context) => SafetyFlowPage(
  title: 'Chaperone view',
  band: true,
  action: 'Done',
  onAction: () => context.go('/discover/ds-01'),
  children: const [
    FlowCallout('Chaperone view · read only'),
    ScreenColumn(
      gap: 8,
      children: [
        ChatBubble(
          text: 'Assalam o alaikum, nice to meet you.',
          incomingColor: AppColors.maroon,
        ),
        ChatBubble(text: 'Walaikum assalam, likewise!', mine: true),
      ],
    ),
  ],
);
