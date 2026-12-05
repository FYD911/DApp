import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On19SelfieReviewScreen extends ConsumerWidget {
  const On19SelfieReviewScreen({super.key});

  Future<void> _requestReview(
    BuildContext context,
    WidgetRef ref, {
    required bool human,
  }) async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          human ? 'Ask for a person to review' : 'Estimate my age by selfie',
        ),
        content: Text(
          human
              ? 'Save a sample review request. The demo does not send photos or contact a reviewer.'
              : 'Return to the camera frame to use the sample selfie. This demo does not estimate your real age.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(human ? 'Save demo request' : 'Use sample selfie'),
          ),
        ],
      ),
    );
    if (!context.mounted || accepted != true) return;
    ref.read(onboardingProvider.notifier).save({
      'selfieReview': human ? 'pending' : 'sample-age-check',
    });
    if (!human) {
      _retry(context);
    }
  }

  void _retry(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/onboarding/on-08');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => OnboardingScaffold(
    hasHeroIcon: true,
    title: 'Check pending or failed',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignStatusHero(
          icon: 'selfie-failure',
          title: 'We could not confirm that',
          detail:
              'The selfie did not match well enough. This happens with low light.',
        ),
        Column(
          spacing: 8,
          children: [
            DesignRow(
              icon: 'selfie-retry',
              title: 'Try again',
              subtitle: 'Face the light, remove glasses',
              onTap: () => _retry(context),
            ),
            DesignRow(
              icon: 'selfie-age',
              title: 'Estimate my age by selfie',
              subtitle: 'Another way to check',
              onTap: () => _requestReview(context, ref, human: false),
            ),
            DesignRow(
              icon: 'selfie-review',
              title: 'Ask for a person to review',
              subtitle: 'Usually within 24 hours',
              onTap: () => _requestReview(context, ref, human: true),
            ),
          ],
        ),
        if (ref.watch(onboardingProvider)['selfieReview'] == 'pending')
          const DesignCopy('Demo review request saved.', size: 13),
      ],
    ),
    footer: AppButton(
      'Updated terms',
      onPressed: () => context.push('/onboarding/on-24'),
    ),
  );
}
