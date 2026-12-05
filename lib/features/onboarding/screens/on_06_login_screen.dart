import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/onboarding_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../onboarding_validation.dart';

class On06LoginScreen extends ConsumerStatefulWidget {
  const On06LoginScreen({super.key});

  @override
  ConsumerState<On06LoginScreen> createState() => _On06LoginScreenState();
}

class _On06LoginScreenState extends ConsumerState<On06LoginScreen> {
  late final _phone = TextEditingController(
    text: ref.read(onboardingProvider)['phone'],
  );
  String? _error;

  void _passkey() {
    final number = _phone.text.trim();
    final error = validateAnswer(
      const OnboardingField('phone', 'Phone number', AnswerKind.phone),
      number,
      ref.read(mockRepositoryProvider),
      today: DateTime.now(),
    );
    setState(() => _error = error);
    if (error != null) return;
    ref.read(onboardingProvider.notifier).save({
      'phone': number,
      'authMethod': 'Passkey',
    });
    context.push('/onboarding/on-23');
  }

  Future<void> _recover(String title) async {
    final repo = ref.read(mockRepositoryProvider);
    final email = await showDialog<String>(
      context: context,
      builder: (_) => _RecoveryDialog(title: title, repository: repo),
    );
    if (email == null || !mounted) return;
    ref.read(onboardingProvider.notifier).save({
      'email': email,
      'authMethod': 'Email',
      'otpPurpose': 'recovery',
    });
    context.push('/onboarding/on-05');
  }

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: 'Log in and recover',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignMiniLogo(),
        const DesignHeading('Welcome back'),
        const DesignCopy('Log in the way you signed up.'),
        DesignField(
          label: 'Phone number',
          hint: '+61 412 345 678',
          controller: _phone,
          keyboard: TextInputType.phone,
          error: _error,
          onSubmitted: (_) => _passkey(),
        ),
        Column(
          spacing: 8,
          children: [
            DesignRow(
              icon: 'passkey',
              title: 'Use passkey',
              subtitle: 'Fastest, no code',
              onTap: _passkey,
            ),
            DesignRow(
              icon: 'recovery-email',
              title: 'Email me a link',
              subtitle: 'For recovery',
              onTap: () => _recover('Email me a link'),
            ),
            DesignRow(
              icon: 'recovery-phone',
              title: 'Lost access to my phone',
              subtitle: 'Recover your account',
              onTap: () => _recover('Recover your account'),
            ),
          ],
        ),
      ],
    ),
    footer: AppButton('Passkey setup', onPressed: _passkey),
  );
}

class _RecoveryDialog extends StatefulWidget {
  const _RecoveryDialog({required this.title, required this.repository});
  final String title;
  final MockRepository repository;

  @override
  State<_RecoveryDialog> createState() => _RecoveryDialogState();
}

class _RecoveryDialogState extends State<_RecoveryDialog> {
  final _controller = TextEditingController();
  String? _error;

  void _submit() {
    final email = _controller.text.trim();
    final error = validateAnswer(
      const OnboardingField('email', 'Email address', AnswerKind.email),
      email,
      widget.repository,
      today: DateTime.now(),
    );
    if (error == null) {
      Navigator.pop(context, email);
    } else {
      setState(() => _error = error);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: DesignField(
      label: 'Email address',
      hint: 'name@example.com',
      controller: _controller,
      keyboard: TextInputType.emailAddress,
      error: _error,
      onSubmitted: (_) => _submit(),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      TextButton(
        onPressed: _submit,
        child: const Text('Continue with demo code'),
      ),
    ],
  );
}
