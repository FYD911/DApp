import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/demo_data.dart';
import '../../../data/repositories/mock_repository.dart';

class On10VoiceInterviewScreen extends ConsumerStatefulWidget {
  const On10VoiceInterviewScreen({super.key});

  @override
  ConsumerState<On10VoiceInterviewScreen> createState() =>
      _On10VoiceInterviewScreenState();
}

class _On10VoiceInterviewScreenState
    extends ConsumerState<On10VoiceInterviewScreen>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );
  late String _answer;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _answer = ref.read(onboardingProvider)['sunday'] ?? sampleVoiceResponse;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updatePulse();
  }

  void _updatePulse() {
    if (_paused || MediaQuery.disableAnimationsOf(context)) {
      _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  void _draft({bool skip = false}) {
    ref.read(onboardingProvider.notifier).save({'sunday': skip ? '' : _answer});
    context.push('/onboarding/on-11');
  }

  Future<void> _type() async {
    final value = await editDesignText(
      context,
      title: voiceQuestion,
      initialValue: _answer,
    );
    if (mounted && value != null) setState(() => _answer = value);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    hasHeroIcon: true,
    footerBottom: 16,
    title: 'AI voice interview',
    onBack: () async {
      final result = await openDesignSheet(context, 45);
      if (!mounted || result?.confirmed != true) return;
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/onboarding/on-09');
      }
    },
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            spacing: 12,
            children: [
              AnimatedBuilder(
                animation: _pulse,
                child: Container(
                  width: 150,
                  height: 150,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      radius: .707,
                      colors: [
                        AppColors.hot,
                        AppColors.hot,
                        AppColors.maroon,
                        AppColors.maroon,
                      ],
                      stops: [0, .42, .43, 1],
                    ),
                  ),
                  child: const DesignIcon('voice-microphone', 44),
                ),
                builder: (_, child) => Transform.scale(
                  scale: 1 + .045 * _pulse.value,
                  child: child,
                ),
              ),
              Text(
                _paused ? 'Paused' : 'Listening…',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const DesignCopy('Question 4 of 12'),
            ],
          ),
        ),
        const DesignPanel(
          strong: true,
          child: _Transcript(label: 'AI host', text: voiceQuestion, host: true),
        ),
        DesignPanel(
          child: _Transcript(
            label: 'You',
            text: _answer.isEmpty ? 'No answer yet.' : _answer,
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            DesignPill(
              _paused ? 'Resume' : 'Pause',
              onPressed: () {
                setState(() => _paused = !_paused);
                _updatePulse();
              },
            ),
            DesignPill('Skip', onPressed: () => _draft(skip: true)),
            DesignPill('Type instead', onPressed: _type),
          ],
        ),
      ],
    ),
    footer: AppButton('Profile draft review', onPressed: _draft),
  );
}

class _Transcript extends StatelessWidget {
  const _Transcript({
    required this.label,
    required this.text,
    this.host = false,
  });
  final String label;
  final String text;
  final bool host;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 10,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: host ? AppColors.hot : AppColors.text,
        ),
      ),
      Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontSize: host ? 16 : 15),
      ),
    ],
  );
}
