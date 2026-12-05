import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On26IdentityScreen extends ConsumerStatefulWidget {
  const On26IdentityScreen({super.key});

  @override
  ConsumerState<On26IdentityScreen> createState() => _On26IdentityScreenState();
}

class _On26IdentityScreenState extends ConsumerState<On26IdentityScreen> {
  static const _genders = ['Woman', 'Man', 'Non-binary'];
  static const _orientations = [
    'Straight',
    'Gay',
    'Lesbian',
    'Bisexual',
    'Queer',
    'Asexual',
  ];
  late String _gender = ref.read(onboardingProvider)['gender'] ?? 'Woman';
  late final Set<String> _orientation =
      (ref.read(onboardingProvider)['orientation'] ?? 'Straight')
          .split('|')
          .where((value) => value.isNotEmpty)
          .toSet();
  late final _pronouns = TextEditingController(
    text: ref.read(onboardingProvider)['pronouns'],
  );
  late bool _visible = ref.read(onboardingProvider)['identityVisible'] != 'no';
  bool _showOrientationError = false;

  @override
  void dispose() {
    _pronouns.dispose();
    super.dispose();
  }

  Future<void> _moreGenders() async {
    final gender = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('More options'),
        children: [
          for (final option in ['Self-describe', 'Prefer not to say'])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, option),
              child: Text(option),
            ),
        ],
      ),
    );
    if (!mounted || gender == null) return;
    if (gender == 'Self-describe') {
      final value = await editDesignText(
        context,
        title: 'Describe your gender',
        initialValue: _genders.contains(_gender) ? '' : _gender,
      );
      if (!mounted || value == null || value.trim().isEmpty) return;
      setState(() => _gender = value.trim());
    } else {
      setState(() => _gender = gender);
    }
  }

  Future<void> _suggest() async {
    final value = await editDesignText(
      context,
      title: 'Suggest an option',
      initialValue: ref.read(onboardingProvider)['identitySuggestion'] ?? '',
    );
    if (!mounted || value == null) return;
    ref.read(onboardingProvider.notifier).save({
      'identitySuggestion': value.trim(),
    });
  }

  void _save() {
    if (_orientation.isEmpty) {
      setState(() => _showOrientationError = true);
      return;
    }
    ref.read(onboardingProvider.notifier).save({
      'gender': _gender,
      'orientation': _orientation.join('|'),
      'pronouns': _pronouns.text.trim(),
      'identityVisible': _visible ? 'yes' : 'no',
    });
    context.push('/onboarding/on-27');
  }

  Widget _choice(String option, bool selected, VoidCallback onPressed) =>
      ChoiceChip(
        label: Text(option),
        selected: selected,
        showCheckmark: false,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        labelPadding: const EdgeInsets.symmetric(horizontal: 8),
        labelStyle: TextStyle(
          color: selected ? AppColors.dark : AppColors.text,
        ),
        selectedColor: AppColors.text,
        backgroundColor: AppColors.surface,
        shape: const StadiumBorder(),
        side: BorderSide.none,
        onSelected: (_) => onPressed(),
      );

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    footerBottom: 16,
    title: 'Identity',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('How do you identify?'),
        const DesignCopy('Gender'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in _genders)
              _choice(
                option,
                _gender == option,
                () => setState(() => _gender = option),
              ),
            _choice(
              _genders.contains(_gender) ? 'More options' : _gender,
              !_genders.contains(_gender),
              _moreGenders,
            ),
          ],
        ),
        const DesignCopy('Orientation, up to 3'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in {..._orientations, ..._orientation})
              _choice(option, _orientation.contains(option), () {
                setState(() {
                  if (!_orientation.remove(option) && _orientation.length < 3) {
                    _orientation.add(option);
                  }
                  _showOrientationError = false;
                });
              }),
          ],
        ),
        if (_showOrientationError)
          const DesignCopy('Choose an orientation to continue.'),
        DesignField(label: 'Pronouns', hint: 'she/her', controller: _pronouns),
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
          title: 'Missing something? Suggest an option',
          subtitle: '',
          onTap: _suggest,
        ),
      ],
    ),
    footer: AppButton('Basics and lifestyle', onPressed: _save),
  );
}
