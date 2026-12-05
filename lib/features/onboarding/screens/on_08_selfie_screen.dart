import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On08SelfieScreen extends ConsumerWidget {
  const On08SelfieScreen({super.key});

  void _sample(BuildContext context, WidgetRef ref) {
    ref.read(onboardingProvider.notifier).save({'selfie': 'verified sample'});
    context.push('/onboarding/on-24');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => OnboardingScaffold(
    hasHeroIcon: true,
    title: 'Liveness selfie',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Quick video selfie'),
        const DesignCopy(
          'Turn your head slowly. This proves you are real and matches your photos. Everyone does it.',
        ),
        Center(
          child: Semantics(
            button: true,
            label: 'Check demo selfie',
            child: GestureDetector(
              onTap: () => _sample(context, ref),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 250),
                height: 310,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: const BorderRadius.all(
                    Radius.elliptical(125, 139.5),
                  ),
                  border: Border.all(color: AppColors.hot, width: 4),
                  boxShadow: const [
                    BoxShadow(color: Color(0x55ff007f), blurRadius: 18),
                  ],
                ),
                child: const DesignIcon('selfie-camera', 48),
              ),
            ),
          ),
        ),
        const DesignCopy(
          'Your face data is stored safely. You can delete it any time in Safety.',
          size: 13,
        ),
        Center(
          child: DesignPill(
            'Check demo selfie',
            onPressed: () => _sample(context, ref),
          ),
        ),
      ],
    ),
    footer: AppButton(
      'Check pending or failed',
      onPressed: () => context.push('/onboarding/on-19'),
    ),
  );
}
