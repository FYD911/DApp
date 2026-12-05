import 'dart:async';
import 'dart:math' as math;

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

class _On05OtpScreenState extends ConsumerState<On05OtpScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  int _seconds = 24;
  int _attempt = 0;
  late final _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );
  bool _verified = false;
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

  Future<void> _verify(String code) async {
    if (_verified) return;
    if (code.length != 6) {
      if (_error != null) setState(() => _error = null);
      return;
    }
    final error = validateAnswer(
      const OnboardingField('otp', '6-digit code', AnswerKind.otp),
      code,
      ref.read(mockRepositoryProvider),
      today: DateTime.now(),
    );
    setState(() => _error = error);
    if (error != null) {
      if (!MediaQuery.disableAnimationsOf(context)) _shake.forward(from: 0);
      return;
    }
    _verified = true;
    FocusManager.instance.primaryFocus?.unfocus();
    _timer?.cancel();
    final purpose = ref.read(onboardingProvider)['otpPurpose'];
    ref.read(onboardingProvider.notifier).save({'otpVerified': 'yes'});
    await context.push(
      purpose == 'recovery' ? '/onboarding/on-23' : '/onboarding/on-21',
    );
    if (!mounted) return;
    setState(() {
      _verified = false;
      _attempt++;
    });
    if (_seconds > 0) _startCountdown();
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
      _error = null;
      _attempt++;
    });
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _shake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final demoCode = ref.watch(mockRepositoryProvider).otp;
    final session = ref.watch(onboardingProvider);
    final destination = switch (session['authMethod']?.toLowerCase()) {
      'email' => session['email'] ?? 'your email',
      'apple' || 'google' => 'your demo account',
      _ => session['phone'] ?? '+61 412 345 678',
    };
    return OnboardingScaffold(
      title: 'Code verify',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Enter the code'),
          DesignCopy('We sent a 6-digit code to $destination.'),
          AnimatedBuilder(
            animation: _shake,
            child: OtpBoxes(key: ValueKey(_attempt), onChanged: _verify),
            builder: (_, child) => Transform.translate(
              offset: Offset(
                8 * math.sin(_shake.value * 6 * math.pi) * (1 - _shake.value),
                0,
              ),
              child: child,
            ),
          ),
          DesignCopy('Demo code: $demoCode', size: 12),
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
      footer: AppButton("Didn't get the code?", onPressed: _help),
    );
  }
}
