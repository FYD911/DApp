import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_widgets.dart';

final _typeFeedbackProvider = StateProvider(
  (ref) => (
    traits: Set<String>.unmodifiable(
      ref.watch(mockRepositoryProvider).traits.take(6),
    ),
    helpful: true,
    useAi: true,
  ),
);

class Ds16TypeFeedbackScreen extends ConsumerWidget {
  const Ds16TypeFeedbackScreen({super.key});

  Future<void> _editTraits(
    BuildContext context,
    WidgetRef ref,
    Set<String> current,
    List<String> options,
  ) async {
    final draft = {...current};
    final selected = await showDialog<Set<String>>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Edit traits'),
          scrollable: true,
          content: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final trait in options)
                DesignPill(
                  trait,
                  selected: draft.contains(trait),
                  onPressed: () => setDialogState(() {
                    if (!draft.remove(trait)) draft.add(trait);
                  }),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(context, Set<String>.unmodifiable(draft)),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (!context.mounted || selected == null) return;
    final notifier = ref.read(_typeFeedbackProvider.notifier);
    notifier.update(
      (data) => (traits: selected, helpful: data.helpful, useAi: data.useAi),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = ref.watch(mockRepositoryProvider).traits;
    final data = ref.watch(_typeFeedbackProvider);
    final notifier = ref.read(_typeFeedbackProvider.notifier);
    return DiscoverPage(
      title: 'Your Type and feedback',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          DesignPanel(
            strong: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [
                const Text(
                  'Your type lately',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xffff83c3),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
                const Text(
                  'Outdoorsy, warm, family-first',
                  style: TextStyle(
                    fontSize: 22,
                    height: 1.25,
                    color: AppColors.text,
                    fontWeight: FontWeight.w800,
                    fontVariations: [FontVariation('wght', 800)],
                    letterSpacing: 0,
                  ),
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final trait in data.traits.take(4)) DesignPill(trait),
                  ],
                ),
              ],
            ),
          ),
          const DesignCopy('Are your picks good?'),
          Wrap(
            spacing: 8,
            children: [
              for (final helpful in [true, false])
                DesignPill(
                  helpful ? 'Good' : 'Not good',
                  selected: data.helpful == helpful,
                  onPressed: () => notifier.update(
                    (value) => (
                      traits: value.traits,
                      helpful: helpful,
                      useAi: value.useAi,
                    ),
                  ),
                ),
            ],
          ),
          Column(
            spacing: 8,
            children: [
              DesignRow(
                title: 'Edit traits',
                verticalPadding: 9,
                minHeight: 54,
                subtitle: '${data.traits.length} of ${options.length}',
                onTap: () => _editTraits(context, ref, data.traits, options),
              ),
              Semantics(
                toggled: data.useAi,
                child: DesignRow(
                  title: 'Use AI for this',
                  verticalPadding: 9,
                  minHeight: 54,
                  subtitle: '',
                  trailing: DesignSwitch(enabled: data.useAi),
                  onTap: () => notifier.update(
                    (value) => (
                      traits: value.traits,
                      helpful: value.helpful,
                      useAi: !value.useAi,
                    ),
                  ),
                ),
              ),
              DesignRow(
                title: 'Share my type',
                verticalPadding: 9,
                minHeight: 54,
                subtitle: '',
                onTap: () async {
                  await Clipboard.setData(
                    ClipboardData(text: 'My type: ${data.traits.join(', ')}'),
                  );
                  if (context.mounted)
                    showDiscoverMessage(context, 'Your type was copied');
                },
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Reset feed',
        onPressed: () => context.push('/discover/ds-17'),
      ),
    );
  }
}
