import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_widgets.dart';

final _scheduledBoostProvider = StateProvider<bool>((ref) => false);

class Ds15BoostScreen extends ConsumerWidget {
  const Ds15BoostScreen({super.key});

  Future<void> _schedule(BuildContext context, WidgetRef ref) async {
    final scheduled = ref.read(_scheduledBoostProvider);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          scheduled ? 'Cancel next boost?' : 'Schedule my next boost',
        ),
        content: const Text('Sunday at 7 pm'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Back'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(scheduled ? 'Cancel boost' : 'Schedule'),
          ),
        ],
      ),
    );
    if (!context.mounted || confirm != true) return;
    ref.read(_scheduledBoostProvider.notifier).state = !scheduled;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final city = ref.watch(onboardingProvider)['city'] ?? 'Melbourne';
    final scheduled = ref.watch(_scheduledBoostProvider);
    return DiscoverPage(
      title: 'Boost status and results',
      hasHeroIcon: true,
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DesignStatusHero(
            icon: 'boost-live',
            title: 'Boost is live',
            detail: 'You are shown first in $city for 30 minutes.',
          ),
          Row(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (value, label) in repo.boostStats)
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        Text(
                          value,
                          style: const TextStyle(
                            fontSize: 24,
                            color: AppColors.hot,
                            fontWeight: FontWeight.w800,
                            fontVariations: [FontVariation('wght', 800)],
                            letterSpacing: 0,
                            height: 1.25,
                          ),
                        ),
                        DesignCopy(label, size: 12, align: TextAlign.center),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          DesignRow(
            title: 'Schedule my next boost',
            subtitle: scheduled
                ? 'Scheduled: Sunday 7 pm'
                : 'Best time: Sunday 7 pm',
            onTap: () => _schedule(context, ref),
          ),
        ],
      ),
      footer: AppButton(
        'Spotlight',
        onPressed: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Spotlight'),
            content: const Text(
              'Boost puts your profile first for 30 minutes.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
