import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On35DatingBackgroundScreen extends ConsumerStatefulWidget {
  const On35DatingBackgroundScreen({super.key});

  @override
  ConsumerState<On35DatingBackgroundScreen> createState() =>
      _On35DatingBackgroundScreenState();
}

class _On35DatingBackgroundScreenState
    extends ConsumerState<On35DatingBackgroundScreen> {
  static const _options = ['Yes, a few', 'Once or twice', 'Never'];
  static const _topics = [
    'Ghosting',
    'Too many swipes',
    'Fake profiles',
    'Small talk',
  ];

  late String _experience = switch (ref.read(
    onboardingProvider,
  )['experience']) {
    'Yes' || null => 'Yes, a few',
    'No' => 'Never',
    final String stored => stored,
  };
  late final _feedback =
      (ref.read(onboardingProvider)['feedbackNotes'] ?? 'Too many swipes')
          .split('|')
          .where((item) => item.isNotEmpty)
          .toSet();

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    bodyTopPadding: 12,
    title: 'Dating background',
    footerBottom: 16,
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Have you used dating apps before?'),
        const DesignCopy(
          'Optional. We use this to tailor your tips and coaching week 1.',
        ),
        Column(
          spacing: 8,
          children: [
            for (final option in _options)
              DesignRadioCard(
                option,
                selected: option == _experience,
                onTap: () => setState(
                  () => _experience = option == _experience ? '' : option,
                ),
              ),
          ],
        ),
        const DesignCopy('What did not work?'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final topic in _topics)
              DesignPill(
                topic,
                selected: _feedback.contains(topic),
                onPressed: () => setState(() {
                  if (!_feedback.remove(topic)) _feedback.add(topic);
                }),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Preferences',
      onPressed: () {
        ref.read(onboardingProvider.notifier).save({
          'experience': _experience,
          'feedbackNotes': _feedback.join('|'),
        });
        context.push('/onboarding/on-14');
      },
    ),
  );
}
