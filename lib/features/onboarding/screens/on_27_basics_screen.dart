import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On27BasicsScreen extends ConsumerStatefulWidget {
  const On27BasicsScreen({super.key});

  @override
  ConsumerState<On27BasicsScreen> createState() => _On27BasicsScreenState();
}

class _On27BasicsScreenState extends ConsumerState<On27BasicsScreen> {
  static const _fields = [
    ('height', 'Height', '168 cm', 'Public'),
    ('work', 'Work', 'Product designer', 'Matches only'),
    ('education', 'Education', 'Monash University', 'Public'),
    ('languages', 'Languages', 'English, Urdu', 'Public'),
    ('drinking', 'Drinking', 'Socially', 'Public'),
    ('smoking', 'Smoking', 'Never', 'Public'),
    ('datePreference', 'Date I like', 'Coffee and a walk', 'Public'),
  ];
  late final _values = {
    for (final (key, _, sample, _) in _fields)
      key: ref.read(onboardingProvider)[key] ?? sample,
  };

  Future<void> _edit(String key, String label) async {
    final value = await editDesignText(
      context,
      title: label,
      initialValue: _values[key]!,
    );
    if (!mounted || value == null) return;
    setState(() => _values[key] = value.trim());
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    footerBottom: 16,
    title: 'Basics and lifestyle',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('The basics'),
        Column(
          spacing: 8,
          children: [
            for (final (key, label, _, visibility) in _fields)
              DesignRow(
                title: label,
                verticalPadding: 8,
                subtitle: _values[key]!,
                trailing: DesignCopy(visibility, size: 13),
                onTap: () => _edit(key, label),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Done',
      onPressed: () {
        ref.read(onboardingProvider.notifier).save(_values);
        context.push('/onboarding/on-12');
      },
    ),
  );
}
