import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On23PasskeyScreen extends ConsumerWidget {
  const On23PasskeyScreen({super.key});

  Future<void> _continue(BuildContext context, WidgetRef ref) async {
    final choice = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add a passkey'),
        content: const Text(
          'Save a demo passkey choice or skip setup. This demo does not register a credential or request biometrics.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, 'skipped'),
            child: const Text('Skip passkey'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, 'demo'),
            child: const Text('Set up demo passkey'),
          ),
        ],
      ),
    );
    if (!context.mounted || choice == null) return;
    ref.read(onboardingProvider.notifier).save({'passkey': choice});
    context.push('/onboarding/on-28');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => OnboardingScaffold(
    hasHeroIcon: true,
    title: 'Passkey setup',
    body: const Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DesignStatusHero(
          icon: 'passkey-setup',
          title: 'Add a passkey',
          detail:
              'Sign in with your face or fingerprint. No codes, nothing to remember.',
        ),
        Column(
          spacing: 8,
          children: [
            DesignRow(
              title: 'Stored on this phone',
              subtitle: 'Synced with your Apple or Google account',
            ),
            DesignRow(title: 'Can not be phished', subtitle: ''),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'New-device approval',
      onPressed: () => _continue(context, ref),
    ),
  );
}
