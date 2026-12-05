import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On32DuplicateAccountScreen extends ConsumerStatefulWidget {
  const On32DuplicateAccountScreen({super.key});

  @override
  ConsumerState<On32DuplicateAccountScreen> createState() =>
      _On32DuplicateAccountScreenState();
}

class _On32DuplicateAccountScreenState
    extends ConsumerState<On32DuplicateAccountScreen> {
  late bool _older = ref.read(onboardingProvider)['accountChoice'] != 'new';

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    bodyTopPadding: 12,
    title: 'Duplicate account',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('You already have an account'),
        const DesignCopy(
          'We found an older account with this phone. Which one do you want to keep?',
        ),
        Column(
          spacing: 8,
          children: [
            DesignRadioCard(
              'Keep my older account',
              detail: 'Joined Mar 2026 · 12 matches',
              selected: _older,
              onTap: () => setState(() => _older = true),
            ),
            DesignRadioCard(
              'Keep this new account',
              detail: 'The older one will be deleted',
              selected: !_older,
              onTap: () => setState(() => _older = false),
            ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Still your number?',
      onPressed: () {
        ref.read(onboardingProvider.notifier).save({
          'accountChoice': _older ? 'older' : 'new',
        });
        context.push('/onboarding/on-36');
      },
    ),
  );
}
