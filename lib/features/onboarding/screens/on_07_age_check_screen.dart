import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/onboarding_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../onboarding_validation.dart';

class On07AgeCheckScreen extends ConsumerStatefulWidget {
  const On07AgeCheckScreen({super.key});

  @override
  ConsumerState<On07AgeCheckScreen> createState() => _On07AgeCheckScreenState();
}

class _On07AgeCheckScreenState extends ConsumerState<On07AgeCheckScreen> {
  late final List<TextEditingController> _parts;
  String? _error;

  @override
  void initState() {
    super.initState();
    final saved = (ref.read(onboardingProvider)['birth'] ?? '').split('/');
    _parts = List.generate(
      3,
      (i) => TextEditingController(text: saved.length == 3 ? saved[i] : ''),
    );
  }

  @override
  void dispose() {
    for (final field in _parts) {
      field.dispose();
    }
    super.dispose();
  }

  Future<void> _confirm() async {
    final values = _parts.map((field) => field.text.trim()).toList();
    final birthday = values.join('/');
    final today = DateTime.now();
    final error = validateAnswer(
      const OnboardingField('birth', 'birth date', AnswerKind.birthDate),
      birthday,
      ref.read(mockRepositoryProvider),
      today: today,
    );
    setState(() => _error = error);
    if (error != null) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final date = DateTime(
      int.parse(values[2]),
      int.parse(values[1]),
      int.parse(values[0]),
    );
    final birthdayThisYear = DateTime(today.year, date.month, date.day);
    final age =
        today.year - date.year - (today.isBefore(birthdayThisYear) ? 1 : 0);
    final monthYear = MaterialLocalizations.of(context).formatMonthYear(date);
    final formatted = '${date.day} $monthYear';
    final accepted = await openDesignSheet(
      context,
      51,
      title: "You're $age",
      detail: 'Born $formatted. You can change this once.',
    );
    if (!mounted || accepted?.confirmed != true) return;
    ref.read(onboardingProvider.notifier).save({'birth': birthday});
    context.push('/onboarding/on-08');
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: 'Age check',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading("When's your birthday?"),
        const DesignCopy(
          'You must be 18 or older. Your age shows on your card, not your birth date.',
        ),
        Row(
          spacing: 10,
          children: [
            for (final (index, (label, hint)) in [
              ('Day', '14'),
              ('Month', '03'),
              ('Year', '1997'),
            ].indexed)
              Expanded(
                child: DesignField(
                  label: label,
                  hint: hint,
                  controller: _parts[index],
                  keyboard: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(index == 2 ? 4 : 2),
                  ],
                  onSubmitted: (_) => index == 2
                      ? _confirm()
                      : FocusScope.of(context).nextFocus(),
                ),
              ),
          ],
        ),
        if (_error case final String error)
          Text(
            error,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        const DesignNotice(
          'birth-info',
          'Why we ask: adults only, by law and by our house rules.',
          subdued: true,
        ),
      ],
    ),
    footer: AppButton('Birth date confirm', onPressed: _confirm),
  );
}
