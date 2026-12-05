import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/demo_data.dart';
import '../../../data/repositories/mock_repository.dart';

class On20HouseRulesScreen extends ConsumerWidget {
  const On20HouseRulesScreen({super.key});

  Future<void> _continue(BuildContext context, WidgetRef ref) async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Our house rules'),
        content: const Text(
          'Confirm that you agree to the house rules to build your profile.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Back'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('I agree to the house rules'),
          ),
        ],
      ),
    );
    if (!context.mounted || accepted != true) return;
    ref.read(onboardingProvider.notifier).save({'rules': 'yes'});
    context.push('/onboarding/on-16');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => OnboardingScaffold(
    title: 'House rules',
    footerBottom: 16,
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Our house rules'),
        Column(
          spacing: 8,
          children: [
            for (final (icon, title, detail) in houseRules)
              DesignRow(icon: icon, title: title, subtitle: detail),
          ],
        ),
        const DesignCopy(
          'Breaking these can limit or close your account.',
          size: 13,
        ),
      ],
    ),
    footer: AppButton(
      'Profile build choice',
      onPressed: () => _continue(context, ref),
    ),
  );
}
