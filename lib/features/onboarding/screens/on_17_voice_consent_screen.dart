import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On17VoiceConsentScreen extends ConsumerStatefulWidget {
  const On17VoiceConsentScreen({super.key});

  @override
  ConsumerState<On17VoiceConsentScreen> createState() =>
      _On17VoiceConsentScreenState();
}

class _On17VoiceConsentScreenState
    extends ConsumerState<On17VoiceConsentScreen> {
  late bool _agreed = ref.read(onboardingProvider)['voice'] == 'yes';
  bool _invalid = false;

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: 'Voice consent',
    footerBottom: 16,
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        const Center(
          child: CircleAvatar(
            radius: 52,
            backgroundColor: AppColors.surfaceStrong,
            child: DesignIcon('voice-consent', 43),
          ),
        ),
        const Column(
          spacing: 8,
          children: [
            DesignHeading('Before we listen'),
            DesignCopy(
              'Your voice is turned into text to write your profile.',
              align: TextAlign.center,
            ),
          ],
        ),
        const Column(
          spacing: 8,
          children: [
            DesignRow(title: 'Audio is deleted', subtitle: 'After 30 days'),
            DesignRow(
              title: 'Text stays yours',
              subtitle: 'Edit or delete any time',
            ),
            DesignRow(title: 'Never used for ads', subtitle: ''),
          ],
        ),
        Semantics(
          toggled: _agreed,
          child: DesignRow(
            title: 'I agree to voice processing',
            subtitle: 'You can switch to typing any time',
            trailing: DesignSwitch(enabled: _agreed),
            onTap: () => setState(() {
              _agreed = !_agreed;
              _invalid = false;
            }),
          ),
        ),
        if (_invalid)
          Text(
            'Agree to voice processing to continue.',
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
      ],
    ),
    footer: AppButton(
      'AI voice interview',
      onPressed: () {
        if (!_agreed) {
          setState(() => _invalid = true);
          return;
        }
        ref.read(onboardingProvider.notifier).save({'voice': 'yes'});
        context.push('/onboarding/on-10');
      },
    ),
  );
}
