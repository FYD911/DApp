import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/demo_data.dart';
import '../../../data/repositories/mock_repository.dart';

class On24TermsScreen extends ConsumerWidget {
  const On24TermsScreen({super.key});

  Future<void> _accept(BuildContext context, WidgetRef ref) async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Updated terms'),
        content: const Text(
          'Accept the updated demo terms to continue to your privacy choices.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Back'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Accept updated terms'),
          ),
        ],
      ),
    );
    if (!context.mounted || accepted != true) return;
    ref.read(onboardingProvider.notifier).save({'terms': 'yes'});
    context.push('/onboarding/on-25');
  }

  void _read(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              const DesignHeading('Updated demo terms', size: 24),
              const DesignCopy(
                'The demo includes the following changes from 1 December 2026.',
              ),
              for (final (title, detail) in termsChanges)
                DesignRow(title: title, subtitle: detail),
              AppButton('Close', onPressed: () => Navigator.pop(sheetContext)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => OnboardingScaffold(
    title: 'Updated terms',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('We updated our terms'),
        const DesignCopy('Here is what changed on 1 December 2026.'),
        Column(
          spacing: 8,
          children: [
            for (final (title, detail) in termsChanges)
              DesignRow(title: title, subtitle: detail),
            DesignRow(
              title: 'Read the full terms',
              subtitle: '',
              onTap: () => _read(context),
            ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Privacy and consent centre',
      onPressed: () => _accept(context, ref),
    ),
  );
}
