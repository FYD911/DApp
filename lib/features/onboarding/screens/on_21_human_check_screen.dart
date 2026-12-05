import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/onboarding_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../onboarding_validation.dart';

class On21HumanCheckScreen extends ConsumerStatefulWidget {
  const On21HumanCheckScreen({super.key});

  @override
  ConsumerState<On21HumanCheckScreen> createState() =>
      _On21HumanCheckScreenState();
}

class _On21HumanCheckScreenState extends ConsumerState<On21HumanCheckScreen> {
  final _answer = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _answer.dispose();
    super.dispose();
  }

  void _check() {
    final answer = _answer.text.trim();
    final error = validateAnswer(
      const OnboardingField('human', 'answer', AnswerKind.human),
      answer,
      ref.read(mockRepositoryProvider),
      today: DateTime.now(),
    );
    setState(() => _error = error);
    if (error == null) {
      ref.read(onboardingProvider.notifier).save({'human': answer});
      context.push('/onboarding/on-22');
    }
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    hasHeroIcon: true,
    title: 'Human check',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignStatusHero(
          icon: 'human-check',
          title: 'Quick human check',
          detail:
              'Something looked unusual on this network. Solve this to continue.',
        ),
        Container(
          constraints: const BoxConstraints(minHeight: 200),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
          ),
          child: DesignField(
            label: 'What is 3 + 4?',
            hint: 'Enter the answer',
            controller: _answer,
            keyboard: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(2),
            ],
            error: _error,
            onSubmitted: (_) => _check(),
          ),
        ),
      ],
    ),
    footer: AppButton('Device check', onPressed: _check),
  );
}
