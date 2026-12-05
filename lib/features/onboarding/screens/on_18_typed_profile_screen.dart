import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

import '../demo_coach_booking.dart';

class On18TypedProfileScreen extends ConsumerStatefulWidget {
  const On18TypedProfileScreen({super.key});

  @override
  ConsumerState<On18TypedProfileScreen> createState() =>
      _On18TypedProfileScreenState();
}

class _On18TypedProfileScreenState
    extends ConsumerState<On18TypedProfileScreen> {
  static const _fields = [
    ('bio', 'About me', 'Weekend market regular…'),
    ('goal', 'Looking for', 'Something real'),
    ('sunday', 'My perfect Sunday', 'Market, long walk, dinner with friends'),
  ];
  late final Map<String, TextEditingController> _controllers;
  final _errors = <String, String>{};

  @override
  void initState() {
    super.initState();
    final session = ref.read(onboardingProvider);
    _controllers = {
      for (final (key, _, _) in _fields)
        key: TextEditingController(
          text: session[key] ?? (key == 'sunday' ? _fields.last.$3 : null),
        ),
    };
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _continue() {
    final values = {
      for (final entry in _controllers.entries)
        entry.key: entry.value.text.trim(),
    };
    setState(() {
      _errors.clear();
      for (final (key, label, _) in _fields) {
        if (values[key]!.isEmpty)
          _errors[key] = 'Complete ${label.toLowerCase()} to continue.';
      }
    });
    if (_errors.isNotEmpty) return;
    ref.read(onboardingProvider.notifier).save(values);
    context.push('/onboarding/on-26');
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: 'Typed profile builder',
    footerBottom: 16,
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignProgress('Your profile', 'Step 3 of 10', .3),
        for (final (key, label, hint) in _fields)
          DesignField(
            label: label,
            hint: hint,
            controller: _controllers[key]!,
            error: _errors[key],
            lines: key == 'sunday' ? 4 : 1,
            fillColor: key == 'sunday' ? const Color(0xff383838) : null,
          ),
        const DesignCopy('No AI is used on this path.', size: 13),
      ],
    ),
    footer: Column(
      spacing: 6,
      children: [
        AppButton('Continue', primary: false, onPressed: _continue),
        AppButton(
          'Coach booking',
          onPressed: () => showDemoCoachBooking(context, ref),
        ),
      ],
    ),
  );
}
