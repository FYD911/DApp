import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On25PrivacyScreen extends ConsumerStatefulWidget {
  const On25PrivacyScreen({super.key});

  @override
  ConsumerState<On25PrivacyScreen> createState() => _On25PrivacyScreenState();
}

class _On25PrivacyScreenState extends ConsumerState<On25PrivacyScreen> {
  static const _options = [
    ('analytics', 'Analytics', 'Helps us fix bugs and improve'),
    ('marketing', 'Marketing emails', 'Offers and news'),
    ('offers', 'Personalised offers', 'Based on how you use the app'),
  ];

  late final Map<String, String> _choices = {
    for (final (key, _, _) in _options)
      key:
          ref.read(onboardingProvider)[key] ??
          (key == 'analytics' ? 'yes' : 'no'),
  };

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: 'Privacy and consent centre',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Your privacy choices'),
        const DesignCopy(
          'Needed to run the app is always on. Everything else is your choice.',
        ),
        Column(
          spacing: 8,
          children: [
            Semantics(
              toggled: true,
              enabled: false,
              child: const DesignRow(
                title: 'Needed to run the app',
                verticalPadding: 8.5,
                subtitle: 'Login, safety, payments',
                trailing: DesignSwitch(enabled: true, locked: true),
              ),
            ),
            for (final (key, title, detail) in _options)
              Semantics(
                toggled: _choices[key] == 'yes',
                child: DesignRow(
                  title: title,
                  verticalPadding: 8.5,
                  subtitle: detail,
                  trailing: DesignSwitch(enabled: _choices[key] == 'yes'),
                  onTap: () => setState(() {
                    _choices[key] = _choices[key] == 'yes' ? 'no' : 'yes';
                  }),
                ),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Done',
      onPressed: () {
        ref.read(onboardingProvider.notifier).save(_choices);
        context.push('/onboarding/on-09');
      },
    ),
  );
}
