import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../core/widgets/otp_boxes.dart';
import '../../../data/models/onboarding_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../onboarding_validation.dart';

class On05OtpScreen extends ConsumerStatefulWidget {
  const On05OtpScreen({super.key});

  @override
  ConsumerState<On05OtpScreen> createState() => _On05OtpScreenState();
}

class _On05OtpScreenState extends ConsumerState<On05OtpScreen> {
  Timer? _timer;
  int _seconds = 24;
  int _attempt = 0;
  String _code = '';
  String? _error;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _seconds--);
      if (_seconds <= 0) timer.cancel();
    });
  }

  void _verify() {
    final error = validateAnswer(
      const OnboardingField('otp', '6-digit code', AnswerKind.otp),
      _code,
      ref.read(mockRepositoryProvider),
      today: DateTime.now(),
    );
    setState(() => _error = error);
    if (error != null) return;
    _timer?.cancel();
    final purpose = ref.read(onboardingProvider)['otpPurpose'];
    ref.read(onboardingProvider.notifier).save({'otpVerified': 'yes'});
    context.push(
      purpose == 'recovery' ? '/onboarding/on-23' : '/onboarding/on-21',
    );
  }

  Future<void> _help() async {
    final resend = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 14,
            children: [
              const DesignHeading("Didn't get the code?", size: 24),
              DesignCopy(
                _seconds == 0
                    ? 'You can request a new demo code now.'
                    : 'Wait for the countdown before requesting a new demo code.',
              ),
              if (_seconds == 0)
                AppButton(
                  'Resend code',
                  onPressed: () => Navigator.pop(context, true),
                ),
              AppButton(
                'Back to code',
                primary: false,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
    if (resend != true || !mounted) return;
    setState(() {
      _seconds = 24;
      _code = '';
      _error = null;
      _attempt++;
    });
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final demoCode = ref.watch(mockRepositoryProvider).otp;
    return OnboardingScaffold(
      title: 'Code verify',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Enter the code'),
          DesignCopy(
            'Enter the six-digit demo code below. Demo code: $demoCode',
          ),
          OtpBoxes(
            key: ValueKey(_attempt),
            onChanged: (value) => setState(() {
              _code = value;
              _error = null;
            }),
            onSubmitted: _verify,
          ),
          DesignCopy(
            _seconds > 0
                ? 'Resend in 0:${_seconds.toString().padLeft(2, '0')}'
                : 'You can resend the code now.',
            size: 13,
          ),
          if (_error case final String error)
            Text(
              error,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      ),
      footer: Column(
        spacing: 8,
        children: [
          AppButton(
            'Verify code',
            outlined: true,
            primary: false,
            onPressed: _verify,
          ),
          AppButton("Didn't get the code?", onPressed: _help),
        ],
      ),
    );
  }
}
