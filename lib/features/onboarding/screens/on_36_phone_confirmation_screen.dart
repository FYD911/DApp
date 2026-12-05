import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On36PhoneConfirmationScreen extends ConsumerStatefulWidget {
  const On36PhoneConfirmationScreen({super.key});

  @override
  ConsumerState<On36PhoneConfirmationScreen> createState() =>
      _On36PhoneConfirmationScreenState();
}

class _On36PhoneConfirmationScreenState
    extends ConsumerState<On36PhoneConfirmationScreen> {
  late bool _keep =
      ref.read(onboardingProvider)['phoneConfirmation'] != 'replace';

  String _maskedPhone(String? phone) {
    final digits = (phone ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7) return '+61 412 *** 678';
    final prefix = digits.substring(0, digits.length - 6);
    final formatted = phone!.startsWith('+61') && prefix.startsWith('61')
        ? '+61 ${prefix.substring(2)}'
        : '${phone.startsWith('+') ? '+' : ''}$prefix';
    return '$formatted *** ${digits.substring(digits.length - 3)}';
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    hasHeroIcon: true,
    title: 'Still your number?',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DesignStatusHero(
          icon: 'on-36-number',
          title: 'Is this still your number?',
          detail: _maskedPhone(ref.watch(onboardingProvider)['phone']),
        ),
        Column(
          spacing: 8,
          children: [
            DesignRadioCard(
              'Yes, this is mine',
              selected: _keep,
              onTap: () => setState(() => _keep = true),
            ),
            DesignRadioCard(
              'I have a new number',
              detail: 'We will send a code',
              selected: !_keep,
              onTap: () => setState(() => _keep = false),
            ),
          ],
        ),
        const DesignNotice(
          'on-36-notice',
          'Skipping makes your account less secure.',
        ),
      ],
    ),
    footer: AppButton(
      'Done',
      onPressed: () {
        ref.read(onboardingProvider.notifier).save({
          'phoneConfirmation': _keep ? 'keep' : 'replace',
        });
        if (_keep) {
          context.go('/discover/ds-01');
        } else {
          context.push('/onboarding/on-06');
        }
      },
    ),
  );
}
