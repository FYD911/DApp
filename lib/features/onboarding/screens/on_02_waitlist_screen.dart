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
      title: 'Waitlist status',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 104,
              height: 104,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.surfaceStrong,
                shape: BoxShape.circle,
              ),
              child: const DesignIcon('waitlist-calendar', 43),
            ),
          ),
          Column(
            spacing: 8,
            children: [
              const DesignHeading('You are on the list'),
              DesignCopy(
                'Dating to Marry opens in $city soon. We let people in by city and zone so every pool is healthy.',
                align: TextAlign.center,
              ),
            ],
          ),
          const Row(
            spacing: 8,
            children: [
              Expanded(child: _WaitlistStat('#1,284', 'your place')),
              Expanded(child: _WaitlistStat('Jan', 'expected')),
            ],
          ),
          Column(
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
          const DesignNotice(
            'waitlist-spark',
            'Invite 3 friends to move up the list.',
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
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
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
            fontWeight: FontWeight.w800,
            color: AppColors.hot,
          ),
        ),
        DesignCopy(label, size: 12),
      ],
    ),
  );
}
