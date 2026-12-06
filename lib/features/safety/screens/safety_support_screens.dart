import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../../likes/likes_session.dart';
import '../safety_flow_widgets.dart';

Widget safetyEmergencyPartner(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Emergency partner',
    action: 'Traveler alert',
    onAction: () => context.push('/safety/sf-13'),
    children: [
      const DesignHeading('Emergency partner'),
      const DesignCopy(
        'Connect a safety app that can alert help during a date.',
      ),
      flowRows([
        DesignRow(
          title: 'Connect',
          subtitle: form.value('Partner'),
          onTap: () async {
            final accepted = await confirmChatAction(
              context,
              'Connect a partner?',
              'Use the local demo safety partner.',
              'Connect',
            );
            if (accepted && context.mounted)
              form.setValue('Partner', 'Demo partner connected');
          },
        ),
        form.toggle('Show badge on profile', enabled: true, solidTrack: true),
      ]),
    ],
  ),
);

Widget safetyTravelerAlert(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Traveler alert',
    action: 'Biometric data',
    onAction: () => context.push('/safety/sf-10'),
    children: [
      const FlowCallout(
        'You are in a place where LGBTQ+ people may face risk.',
      ),
      flowRows([
        form.toggle('Hide me in this area', enabled: true, solidTrack: true),
        flowLink(context, 'Learn more', '/safety/sf-08'),
      ]),
    ],
  ),
);

Widget safetyPolicyWarning(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Policy warning',
    action: 'Account limits',
    onAction: () => context.push('/safety/sf-07'),
    children: [
      const FlowStatusHero(
        icon: 'safety-flag',
        title: 'A warning on your account',
        detail: 'A message you sent broke our rule on respect.',
      ),
      const DesignPanel(
        child: Text(
          'Example: name-calling or insults.',
          style: TextStyle(fontSize: 15, height: 1.55),
        ),
      ),
      flowRows([
        DesignRow(
          title: 'I understand',
          subtitle: '',
          trailing: form.value('Warning').isEmpty
              ? null
              : const DesignIcon('plan-check', 18),
          onTap: () => form.setValue('Warning', 'Acknowledged'),
        ),
        flowLink(context, 'Ask for a review', '/safety/sf-04'),
      ]),
    ],
  ),
);

final _hiddenWordsEdited = StateProvider<bool>((ref) => false);

Widget safetyHiddenWords(BuildContext context) => Consumer(
  builder: (context, ref, _) => FlowForm((context, form) {
    final saved = ref.watch(hiddenWordsProvider);
    final words = saved.isNotEmpty || ref.watch(_hiddenWordsEdited)
        ? saved
        : const ['hey sexy', '💸', 'cashapp'];
    void update(List<String> next) {
      ref.read(hiddenWordsProvider.notifier).state = next;
      ref.read(_hiddenWordsEdited.notifier).state = true;
    }

    return SafetyFlowPage(
      title: 'Hidden words',
      action: 'Hidden likes',
      onAction: () => context.push('/likes/lk-09'),
      children: [
        const DesignHeading('Hidden words'),
        form.field(
          'Add a word or emoji',
          onSubmitted: (value) {
            final word = value.trim();
            if (word.isNotEmpty && !words.contains(word))
              update([...words, word]);
          },
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final word in words)
              DesignPill(
                word,
                onPressed: () =>
                    update(words.where((item) => item != word).toList()),
              ),
          ],
        ),
        form.toggle(
          'Auto-hide harmful comments',
          enabled: true,
          solidTrack: true,
        ),
      ],
    );
  }),
);

Widget safetyRemovedContent(BuildContext context) => Consumer(
  builder: (context, ref, _) => SafetyFlowPage(
    title: 'Content removed',
    action: 'Policy warning',
    onAction: () => context.push('/safety/sf-14'),
    children: [
      const DesignHeading('A photo was removed'),
      ProfilePhoto(
        profile: ref.watch(mockRepositoryProvider).discoverProfile('person-0'),
        height: 200,
        cropPortrait: true,
        portraitColor: const Color(0xfff0e5e5),
        portraitOpacity: .55,
      ),
      const DesignCopy('Reason: shows another person without consent.'),
      flowRows([
        flowLink(context, 'Appeal', '/safety/sf-04'),
        flowNotice(
          context,
          'Our photo rules',
          'Only share photos of other people when they have agreed.',
        ),
      ]),
    ],
  ),
);

Widget safetySupportChat(BuildContext context) => SafetyFlowPage(
  title: 'Support chat',
  action: 'Done',
  onAction: () => context.go('/profile/pr-01'),
  children: const [
    ScreenColumn(
      gap: 8,
      children: [
        ChatBubble(
          text: 'Hi Zara, I am the support assistant. How can I help?',
        ),
        ChatBubble(
          text: 'I was charged twice',
          mine: true,
          outgoingColor: AppColors.hot,
        ),
        ChatBubble(
          text:
              'I can see two charges. A person will review the refund within 24 hours.',
        ),
      ],
    ),
    FlowCallout('Bans, refunds and safety always go to a person.'),
  ],
);
