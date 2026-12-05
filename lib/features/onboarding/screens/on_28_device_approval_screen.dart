import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On28DeviceApprovalScreen extends ConsumerStatefulWidget {
  const On28DeviceApprovalScreen({super.key});

  @override
  ConsumerState<On28DeviceApprovalScreen> createState() =>
      _On28DeviceApprovalScreenState();
}

class _On28DeviceApprovalScreenState
    extends ConsumerState<On28DeviceApprovalScreen> {
  final _code = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _approve() {
    if (_code.text != ref.read(mockRepositoryProvider).otp) {
      setState(() => _error = 'Enter the 6-digit demo code.');
      return;
    }
    ref.read(onboardingProvider.notifier).save({'deviceCode': _code.text});
    context.push('/onboarding/on-32');
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    hasHeroIcon: true,
    title: 'New-device approval',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignStatusHero(
          icon: 'on-28-status',
          title: 'New phone detected',
          detail:
              'Approve this login from your other phone, or enter the code we sent.',
        ),
        DesignField(
          label: '6-digit code',
          hint: '',
          controller: _code,
          error: _error,
          keyboard: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(6),
          ],
          onSubmitted: (_) => _approve(),
        ),
        const DesignNotice(
          'on-28-notice',
          'Not you? Tap Deny on your other phone and change your password.',
        ),
      ],
    ),
    footer: AppButton('Duplicate account', onPressed: _approve),
  );
}
