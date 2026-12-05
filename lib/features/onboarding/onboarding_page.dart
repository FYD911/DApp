import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_widgets.dart';
import '../../data/models/onboarding_models.dart';
import '../../data/repositories/mock_repository.dart';
import 'onboarding_validation.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({required this.id, required this.screen, super.key});
  final String id;
  final OnboardingScreen screen;

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final Map<String, String> _answers;
  final _errors = <String, String>{};
  late final Set<String> _photos;
  bool _email = false;
  bool _resendNotice = false;

  @override
  void initState() {
    super.initState();
    _answers = Map.of(ref.read(onboardingProvider));
    _photos = _selected('photos');
    if (widget.id == 'ON-11' && (_answers['bio'] ?? '').isEmpty) {
      _answers['bio'] = _answers['sunday'] ?? '';
    }
  }

  Set<String> _selected(String key) => (_answers[key] ?? '')
      .split('|')
      .where((value) => value.isNotEmpty)
      .toSet();

  void _update(String key, String value) {
    setState(() {
      _answers[key] = value;
      _errors.remove(key);
    });
  }

  List<OnboardingField> get _fields => _email
      ? const [OnboardingField('email', 'Email address', AnswerKind.email)]
      : widget.screen.fields;

  void _open(String next) => context.push(onboardingPath(next));

  Future<bool> _confirm(String title, String message) async {
    return await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Edit'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('Confirm'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _advance() async {
    final repo = ref.read(mockRepositoryProvider);
    final now = DateTime.now();
    final errors = <String, String>{};
    final response = <String, String>{};
    for (final field in _fields) {
      final value = _answers[field.key]?.trim() ?? '';
      final error = validateAnswer(field, value, repo, today: now);
      if (error != null) errors[field.key] = error;
      response[field.key] = value;
    }
    if (widget.id == 'ON-12') {
      if (_photos.length < 6 || _photos.length > 9) {
        errors['photos'] = 'Choose 6 to 9 sample photos.';
      }
      response['photos'] = _photos.join('|');
    }

    setState(() {
      _errors
        ..clear()
        ..addAll(errors);
    });
    if (errors.isNotEmpty) return;

    if (widget.id == 'ON-07') {
      final accepted = await _confirm(
        'Confirm your birth date',
        response['birth']!,
      );
      if (!accepted || !mounted) return;
    }
    if (widget.id == 'ON-23') response['passkey'] = 'demo';
    if (widget.id == 'ON-08') response['selfie'] = 'verified sample';
    if (widget.id == 'ON-15') response['published'] = 'yes';
    if (widget.id == 'ON-04')
      response['authMethod'] = _email ? 'email' : 'phone';
    ref.read(onboardingProvider.notifier).save(response);
    _open(widget.screen.next);
  }

  Future<void> _alternate(String next) async {
    if (next == 'email') {
      setState(() {
        _email = !_email;
        _errors.clear();
      });
    } else if (next == 'apple' || next == 'google') {
      final provider = next == 'apple' ? 'Apple' : 'Google';
      final accepted = await _confirm(
        'Continue with $provider',
        'Use the sample $provider account for this demo?',
      );
      if (accepted && mounted) {
        ref.read(onboardingProvider.notifier).save({'authMethod': provider});
        _open('ON-05');
      }
    } else {
      if (widget.id == 'ON-01' && _answers['city']?.trim().isNotEmpty == true) {
        ref.read(onboardingProvider.notifier).save({
          'city': _answers['city']!.trim(),
        });
      }
      _open(next);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screen = widget.screen;
    final symbols = {
      'heart': Icons.favorite_rounded,
      'person': Icons.person_outline_rounded,
      'time': Icons.schedule_rounded,
      'calendar': Icons.calendar_today_outlined,
      'gift': Icons.card_giftcard_rounded,
      'camera': Icons.camera_alt_outlined,
      'mic': Icons.mic_none_rounded,
      'shield': Icons.verified_user_outlined,
      'search': Icons.tune_rounded,
    };
    final icon = symbols[screen.symbol] ?? Icons.favorite_rounded;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: AppBackdrop(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                children: [
                  if (context.canPop())
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                        child: IconButton.filledTonal(
                          tooltip: 'Back',
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.chevron_left_rounded),
                        ),
                      ),
                    ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            width: 76,
                            height: 76,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceStrong,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Icon(icon, size: 40, color: AppColors.hot),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          screen.title,
                          style: text.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          screen.body,
                          style: text.bodyMedium?.copyWith(
                            color: AppColors.muted,
                          ),
                        ),
                        if (widget.id == 'ON-02')
                          if (_answers['city'] case final String city)
                            Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: AppCard(child: Text(city)),
                            ),
                        for (final field in _fields)
                          Padding(
                            padding: const EdgeInsets.only(top: 14),
                            child: _field(field),
                          ),
                        if (widget.id == 'ON-05') ...[
                          const SizedBox(height: 12),
                          Text(
                            'Demo code: ${ref.watch(mockRepositoryProvider).otp}',
                          ),
                          if (_resendNotice)
                            const Text('Your demo code is ready to use.'),
                        ],
                        if (widget.id == 'ON-12') _photoPicker(),
                        if (widget.id == 'ON-15') _preview(),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                    child: Column(
                      children: [
                        AppButton(
                          _email ? 'Continue with email' : screen.action,
                          onPressed: _advance,
                        ),
                        if (MediaQuery.viewInsetsOf(context).bottom == 0)
                          for (final item in screen.alternatives.entries)
                            AppButton(
                              item.value == 'email' && _email
                                  ? 'Use phone instead'
                                  : item.key,
                              primary: false,
                              onPressed: () => _alternate(item.value),
                            ),
                        if (widget.id == 'ON-05')
                          AppButton(
                            'Resend code',
                            primary: false,
                            onPressed: () =>
                                setState(() => _resendNotice = true),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(OnboardingField field) {
    final value = _answers[field.key] ?? '';
    final control = switch (field.kind) {
      AnswerKind.consent => SwitchListTile(
        title: Text(field.label),
        value: value == 'yes',
        onChanged: (checked) => _update(field.key, checked ? 'yes' : 'no'),
      ),
      AnswerKind.choice || AnswerKind.multiple => _choices(field, value),
      _ => AppTextField(
        key: ValueKey(field.key),
        label: field.label,
        hint: field.hint,
        initialValue: value,
        length: field.kind == AnswerKind.otp ? 6 : null,
        keyboardType: switch (field.kind) {
          AnswerKind.phone => TextInputType.phone,
          AnswerKind.email => TextInputType.emailAddress,
          AnswerKind.otp || AnswerKind.human => TextInputType.number,
          AnswerKind.birthDate => TextInputType.datetime,
          _ => TextInputType.text,
        },
        onChanged: (text) => _update(field.key, text),
      ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        control,
        if (_errors[field.key] case final String error) _error(error),
      ],
    );
  }

  Widget _choices(OnboardingField field, String value) {
    final multiple = field.kind == AnswerKind.multiple;
    final selected = _selected(field.key);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(field.label),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final option in field.options)
              FilterChip(
                label: Text(option),
                selected: multiple
                    ? selected.contains(option)
                    : value == option,
                onSelected: (enabled) {
                  if (!multiple) {
                    _update(field.key, enabled ? option : '');
                  } else {
                    enabled ? selected.add(option) : selected.remove(option);
                    _update(field.key, selected.join('|'));
                  }
                },
              ),
          ],
        ),
      ],
    );
  }

  Widget _photoPicker() {
    final profiles = ref.watch(mockRepositoryProvider).profiles.take(9);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 14),
        Text('${_photos.length} of 9 selected'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (index, profile) in profiles.indexed)
              FilterChip(
                avatar: CircleAvatar(
                  backgroundImage: AssetImage(profile.photo),
                ),
                label: Text('Photo ${index + 1}'),
                selected: _photos.contains(profile.id),
                onSelected: (enabled) => setState(() {
                  enabled
                      ? _photos.add(profile.id)
                      : _photos.remove(profile.id);
                  _errors.remove('photos');
                }),
              ),
          ],
        ),
        if (_errors['photos'] case final String error) _error(error),
      ],
    );
  }

  Widget _preview() => Padding(
    padding: const EdgeInsets.only(top: 16),
    child: AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_selected('zones').join(' · ')),
          const SizedBox(height: 8),
          Text(_answers['bio'] ?? ''),
          Text(_answers['goal'] ?? ''),
        ],
      ),
    ),
  );

  Widget _error(String message) => Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Text(
      message,
      style: TextStyle(color: Theme.of(context).colorScheme.error),
    ),
  );
}

class OnboardingCompletePage extends ConsumerWidget {
  const OnboardingCompletePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final answers = ref.watch(onboardingProvider);
    return Scaffold(
      body: AppBackdrop(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  children: [
                    const Icon(
                      Icons.favorite_rounded,
                      size: 72,
                      color: AppColors.hot,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      answers['published'] == 'yes'
                          ? 'Your profile is live'
                          : 'You’re all set',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 12),
                    if (answers['bio'] case final String bio)
                      AppCard(child: Text(bio)),
                    const SizedBox(height: 20),
                    AppButton(
                      'Back to welcome',
                      onPressed: () {
                        ref.read(onboardingProvider.notifier).reset();
                        context.go(onboardingPath('ON-01'));
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
