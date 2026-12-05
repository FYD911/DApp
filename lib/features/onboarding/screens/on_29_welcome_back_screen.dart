import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On29WelcomeBackScreen extends ConsumerStatefulWidget {
  const On29WelcomeBackScreen({super.key});

  @override
  ConsumerState<On29WelcomeBackScreen> createState() =>
      _On29WelcomeBackScreenState();
}

class _On29WelcomeBackScreenState extends ConsumerState<On29WelcomeBackScreen> {
  late bool _restore = ref.read(onboardingProvider)['restorePhotos'] != 'no';

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    hasHeroIcon: true,
    title: 'Welcome back',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignStatusHero(
          icon: 'on-29-status',
          title: 'Welcome back, Zara',
          detail:
              'You were away for 3 months. Your matches and chats are still here.',
        ),
        Column(
          spacing: 8,
          children: [
            Semantics(
              toggled: _restore,
              child: DesignRow(
                title: 'Restore my 6 photos',
                subtitle: '',
                trailing: DesignSwitch(enabled: _restore),
                onTap: () => setState(() => _restore = !_restore),
              ),
            ),
            DesignRow(
              title: 'Refresh my prompts',
              subtitle: 'AI suggests 3 new ones',
              onTap: () => context.push('/onboarding/on-13'),
            ),
            DesignRow(
              title: 'Check my preferences',
              subtitle: 'Age, distance, zones',
              onTap: () => context.push('/onboarding/on-14'),
            ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Required details gate',
      onPressed: () {
        final session = ref.read(onboardingProvider);
        ref.read(onboardingProvider.notifier).save({
          'restorePhotos': _restore ? 'yes' : 'no',
          if (_restore && (session['photos'] ?? '').isEmpty)
            'photos': ref
                .read(mockRepositoryProvider)
                .profiles
                .take(6)
                .map((profile) => profile.id)
                .join('|'),
        });
        context.push('/onboarding/on-33');
      },
    ),
  );
}
