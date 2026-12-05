import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/demo_data.dart';
import '../../../data/repositories/mock_repository.dart';
import '../demo_coach_booking.dart';

class On16BuildChoiceScreen extends ConsumerStatefulWidget {
  const On16BuildChoiceScreen({super.key});

  @override
  ConsumerState<On16BuildChoiceScreen> createState() =>
      _On16BuildChoiceScreenState();
}

class _On16BuildChoiceScreenState extends ConsumerState<On16BuildChoiceScreen> {
  late String _selected =
      ref.read(onboardingProvider)['buildChoice'] ??
      profileBuildChoices.first.$1;

  void _open(String choice, String route) {
    ref.read(onboardingProvider.notifier).save({'buildChoice': choice});
    context.push(route);
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: 'Profile build choice',
    footerBottom: 16,
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('How do you want to build your profile?'),
        Column(
          spacing: 10,
          children: [
            for (final (title, detail) in profileBuildChoices)
              DesignRadioCard(
                title,
                detail: detail,
                selected: title == _selected,
                onTap: () => setState(() => _selected = title),
              ),
          ],
        ),
      ],
    ),
    footer: Column(
      spacing: 8,
      children: [
        AppButton(
          'Voice consent',
          onPressed: () =>
              _open(profileBuildChoices.first.$1, '/onboarding/on-17'),
        ),
        AppButton(
          _selected == 'Human coach'
              ? 'Coach booking'
              : 'Typed profile builder',
          primary: false,
          outlined: true,
          onPressed: () {
            if (_selected == 'Human coach') {
              showDemoCoachBooking(context, ref);
            } else {
              _open(
                _selected == 'Guided' ? 'Guided' : 'Myself',
                '/onboarding/on-18',
              );
            }
          },
        ),
      ],
    ),
  );
}
