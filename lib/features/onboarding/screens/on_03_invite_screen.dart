import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/onboarding_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../onboarding_validation.dart';

class On03InviteScreen extends ConsumerStatefulWidget {
  const On03InviteScreen({super.key});

  @override
  ConsumerState<On03InviteScreen> createState() => _On03InviteScreenState();
}

class _On03InviteScreenState extends ConsumerState<On03InviteScreen> {
  final _code = TextEditingController();
  String? _error;

  void _redeem() {
    final code = _code.text.trim().toUpperCase();
    final error = validateAnswer(
      const OnboardingField('invite', 'Invite code', AnswerKind.invite),
      code,
      ref.read(mockRepositoryProvider),
      today: DateTime.now(),
    );
    setState(() => _error = error);
    if (error != null) return;
    ref.read(onboardingProvider.notifier).save({'invite': code});
    context.push('/onboarding/on-09');
  }

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: 'Invite redeem',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Have an invite?'),
        const DesignCopy(
          'Type the code from your invite, or open the link on this phone.',
        ),
        DesignField(
          label: 'Invite code',
          hint: ref.watch(mockRepositoryProvider).invite,
          controller: _code,
          error: _error,
          onSubmitted: (_) => _redeem(),
        ),
        const DesignNotice(
          'invite-info',
          'Codes are one per person and expire after 14 days.',
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: _redeem),
  );
}
