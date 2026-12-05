import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/onboarding_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../onboarding_validation.dart';

class On04SignupScreen extends ConsumerStatefulWidget {
  const On04SignupScreen({super.key});

  @override
  ConsumerState<On04SignupScreen> createState() => _On04SignupScreenState();
}

class _On04SignupScreenState extends ConsumerState<On04SignupScreen> {
  late final TextEditingController _phone;
  late final TextEditingController _email;

  @override
  void initState() {
    super.initState();
    final session = ref.read(onboardingProvider);
    _phone = TextEditingController(text: session['phone']);
    _email = TextEditingController(text: session['email']);
  }

  bool _useEmail = false;
  String? _error;

  String get _label => _useEmail ? 'Email address' : 'Phone number';

  void _next(String method, [Map<String, String> values = const {}]) {
    ref.read(onboardingProvider.notifier).save({
      ...values,
      'authMethod': method,
      'otpPurpose': 'signup',
    });
    context.push('/onboarding/on-05');
  }

  void _submit() {
    final key = _useEmail ? 'email' : 'phone';
    final value = (_useEmail ? _email : _phone).text.trim();
    final field = OnboardingField(
      key,
      _label,
      _useEmail ? AnswerKind.email : AnswerKind.phone,
    );
    final error = validateAnswer(
      field,
      value,
      ref.read(mockRepositoryProvider),
      today: DateTime.now(),
    );
    setState(() => _error = error);
    if (error == null) _next(_useEmail ? 'Email' : 'Phone', {key: value});
  }

  Future<void> _social(String provider) async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Continue with $provider'),
        content: Text('Use the sample $provider account for this demo?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
    if (accepted == true && mounted) _next(provider);
  }

  @override
  void dispose() {
    _phone.dispose();
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final previous = ref.watch(onboardingProvider)['authMethod'] ?? 'Phone';
    return OnboardingScaffold(
      title: 'Sign up',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Create your account'),
          DesignCopy('Last time you used $previous.'),
          DesignField(
            key: ValueKey(_useEmail),
            label: _label,
            hint: _useEmail ? 'name@example.com' : '+61 412 345 678',
            controller: _useEmail ? _email : _phone,
            keyboard: _useEmail
                ? TextInputType.emailAddress
                : TextInputType.phone,
            error: _error,
            onSubmitted: (_) => _submit(),
          ),
          Column(
            spacing: 8,
            children: [
              AppButton(
                _useEmail ? 'Send email code' : 'Continue with phone',
                onPressed: _submit,
              ),
              AppButton(
                'Continue with Apple',
                primary: false,
                filled: true,
                onPressed: () => _social('Apple'),
              ),
              AppButton(
                'Continue with Google',
                primary: false,
                outlined: true,
                onPressed: () => _social('Google'),
              ),
              AppButton(
                _useEmail ? 'Use phone instead' : 'Continue with email',
                primary: false,
                outlined: true,
                onPressed: () => setState(() {
                  _useEmail = !_useEmail;
                  _error = null;
                }),
              ),
            ],
          ),
          const DesignCopy(
            'By continuing you agree to our Terms and Privacy Policy.',
            size: 12.5,
          ),
        ],
      ),
      footer: AppButton('Code verify', onPressed: _submit),
    );
  }
}
