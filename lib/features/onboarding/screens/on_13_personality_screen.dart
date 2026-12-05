import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/demo_data.dart';
import '../../../data/repositories/mock_repository.dart';

class On13PersonalityScreen extends ConsumerStatefulWidget {
  const On13PersonalityScreen({super.key});

  @override
  ConsumerState<On13PersonalityScreen> createState() =>
      _On13PersonalityScreenState();
}

class _On13PersonalityScreenState extends ConsumerState<On13PersonalityScreen> {
  late String _selected =
      ref.read(onboardingProvider)['personality'] ?? personalityOptions[1];

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: 'Personality quiz',
    footerBottom: 16,
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignProgress('Personality', '4 of 10', .4),
        const DesignHeading('At a party, you usually…'),
        Column(
          spacing: 10,
          children: [
            for (final option in personalityOptions)
              DesignRadioCard(
                option,
                selected: option == _selected,
                onTap: () => setState(() => _selected = option),
              ),
          ],
        ),
        const DesignCopy(
          'No right or wrong answers. This shapes your matches, not a label.',
          size: 13,
        ),
      ],
    ),
    footer: AppButton(
      'Personality result',
      onPressed: () {
        ref.read(onboardingProvider.notifier).save({'personality': _selected});
        context.push('/onboarding/on-34');
      },
    ),
  );
}
