import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/demo_data.dart';
import '../../../data/repositories/mock_repository.dart';

class On11DraftReviewScreen extends ConsumerStatefulWidget {
  const On11DraftReviewScreen({super.key});

  @override
  ConsumerState<On11DraftReviewScreen> createState() =>
      _On11DraftReviewScreenState();
}

class _On11DraftReviewScreenState extends ConsumerState<On11DraftReviewScreen> {
  late final Map<String, String> _values;
  final _regenerated = <String>{};
  bool _invalid = false;

  @override
  void initState() {
    super.initState();
    final saved = ref.read(onboardingProvider);
    _values = {
      for (final (key, _, sample) in onboardingDraft)
        key: saved[key]?.isNotEmpty == true ? saved[key]! : sample,
    };
  }

  void _update(String key, String value) => setState(() {
    _values[key] = value;
    _invalid = false;
  });

  Future<void> _edit(String key, String title) async {
    final result = await editDesignText(
      context,
      title: title,
      initialValue: _values[key]!,
    );
    if (mounted && result != null) _update(key, result);
  }

  void _continue() {
    if (_values.values.any((value) => value.isEmpty)) {
      setState(() => _invalid = true);
      return;
    }
    ref.read(onboardingProvider.notifier).save(_values);
    context.push('/onboarding/on-26');
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    footerBottom: 16,
    title: 'Profile draft review',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Your draft profile'),
        const DesignCopy(
          'Written from your interview. Nothing goes live until you approve.',
        ),
        for (final (index, (key, title, sample)) in onboardingDraft.indexed)
          DesignPanel(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  _values[key]!.isEmpty
                      ? 'Draft rejected. Edit or regenerate it.'
                      : _values[key]!,
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    DesignPill('Edit', onPressed: () => _edit(key, title)),
                    DesignPill(
                      'Regenerate',
                      onPressed: () {
                        final value = _regenerated.remove(key)
                            ? sample
                            : onboardingDraftAlternates[index];
                        if (value != sample) _regenerated.add(key);
                        _update(key, value);
                      },
                    ),
                    DesignPill('Reject', onPressed: () => _update(key, '')),
                  ],
                ),
              ],
            ),
          ),
        if (_invalid)
          Text(
            'Complete each draft card before continuing.',
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
      ],
    ),
    footer: AppButton('Identity', onPressed: _continue),
  );
}
