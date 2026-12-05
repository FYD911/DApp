import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On34PersonalityResultScreen extends ConsumerStatefulWidget {
  const On34PersonalityResultScreen({super.key});

  @override
  ConsumerState<On34PersonalityResultScreen> createState() =>
      _On34PersonalityResultScreenState();
}

class _On34PersonalityResultScreenState
    extends ConsumerState<On34PersonalityResultScreen> {
  static const _demoType = 'The Steady Heart';
  late String _type =
      ref.read(onboardingProvider)['personalityType'] ?? _demoType;
  late bool _visible =
      ref.read(onboardingProvider)['personalityVisible'] != 'no';

  Future<void> _editType() async {
    final type = await editDesignText(
      context,
      title: 'I know my type already',
      initialValue: _type == _demoType ? '' : _type,
    );
    if (!mounted || type == null) return;
    setState(() => _type = type.isEmpty ? _demoType : type);
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: 'Personality result',
    footerBottom: 16,
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DesignPanel(
          strong: true,
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Your type',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xffff83c3),
                ),
              ),
              Text(
                _type,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  fontVariations: [FontVariation('wght', 800)],
                ),
              ),
              if (_type == _demoType)
                const Text(
                  'Warm, loyal and calm under pressure. You open up slowly and love deeply.',
                  style: TextStyle(color: AppColors.text),
                ),
            ],
          ),
        ),
        const DesignCopy('You click with'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final type in [
              'The Adventurer',
              'The Planner',
              'The Listener',
            ])
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: const ShapeDecoration(
                  color: AppColors.surface,
                  shape: StadiumBorder(),
                ),
                child: Text(
                  type,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        Column(
          spacing: 8,
          children: [
            Semantics(
              toggled: _visible,
              child: DesignRow(
                title: 'Show on my profile',
                subtitle: '',
                trailing: DesignSwitch(enabled: _visible),
                onTap: () => setState(() => _visible = !_visible),
              ),
            ),
            DesignRow(
              title: 'Retake the quiz',
              subtitle: '',
              onTap: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go('/onboarding/on-13');
                }
              },
            ),
            DesignRow(
              title: 'I know my type already',
              subtitle: 'Enter it yourself',
              onTap: _editType,
            ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Dating background',
      onPressed: () {
        ref.read(onboardingProvider.notifier).save({
          'personalityType': _type,
          'personalityVisible': _visible ? 'yes' : 'no',
        });
        context.push('/onboarding/on-35');
      },
    ),
  );
}
