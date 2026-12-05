import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On02WaitlistScreen extends ConsumerWidget {
  const On02WaitlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(onboardingProvider);
    final city = session['city'] ?? 'Melbourne';
    final zones =
        session['zones']?.replaceAll('|', ', ') ?? 'Dating, Serious & Marriage';
    return OnboardingScaffold(
      hasHeroIcon: true,
      title: 'Waitlist status',
      bodySidePadding: 0,
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DesignStatusHero(
              icon: 'waitlist-calendar',
              title: 'You are on the list',
              detail:
                  'Dating to Marry opens in $city soon. We let people in by city and zone so every pool is healthy.',
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              spacing: 8,
              children: [
                Expanded(child: _WaitlistStat('#1,284', 'your place')),
                Expanded(child: _WaitlistStat('Jan', 'expected')),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              spacing: 8,
              children: [
                DesignRow(
                  title: 'Your zones',
                  subtitle: zones,
                  onTap: () => context.push('/onboarding/on-09'),
                ),
                DesignRow(
                  title: 'City',
                  subtitle: city,
                  onTap: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go('/onboarding/on-01');
                    }
                  },
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: DesignNotice(
              'waitlist-spark',
              'Invite 3 friends to move up the list.',
            ),
          ),
        ],
      ),
      footer: AppButton(
        'Invite redeem',
        onPressed: () => context.push('/onboarding/on-03'),
      ),
    );
  }
}

class _WaitlistStat extends StatelessWidget {
  const _WaitlistStat(this.value, this.label);
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 23,
            height: 1.3,
            fontWeight: FontWeight.w800,
            color: AppColors.hot,
          ),
        ),
        DesignCopy(label, size: 12, height: 1.42),
      ],
    ),
  );
}
