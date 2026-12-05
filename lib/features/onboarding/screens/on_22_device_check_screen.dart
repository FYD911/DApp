import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On22DeviceCheckScreen extends ConsumerWidget {
  const On22DeviceCheckScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => OnboardingScaffold(
    hasHeroIcon: true,
    title: 'Device check',
    body: const Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DesignStatusHero(
          icon: 'device-check',
          title: 'This device needs a check',
          detail: 'We could not confirm this phone is safe.',
        ),
        Column(
          children: [
            _DeviceStep(
              1,
              'Update your phone',
              'Install the latest system update',
            ),
            _DeviceStep(2, 'Turn off developer mode', 'Settings › System'),
            _DeviceStep(3, 'Open the app again'),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Age check',
      onPressed: () {
        ref.read(onboardingProvider.notifier).save({'deviceCheck': 'demo'});
        context.push('/onboarding/on-07');
      },
    ),
  );
}

class _DeviceStep extends StatelessWidget {
  const _DeviceStep(this.number, this.label, [this.note]);
  final int number;
  final String label;
  final String? note;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: number == 1 ? AppColors.actionGradient : null,
                color: number == 3 ? AppColors.outline : AppColors.surface,
                border: Border.all(
                  color: number == 3 ? AppColors.outline : AppColors.hot,
                  width: 2,
                ),
              ),
              child: number == 1
                  ? const DesignIcon('device-done', 14)
                  : Text(
                      '$number',
                      style: TextStyle(
                        color: number == 2 ? AppColors.hot : AppColors.muted,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
            if (number < 3)
              const Expanded(
                child: SizedBox(
                  width: 2,
                  child: ColoredBox(color: AppColors.outline),
                ),
              ),
          ],
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTheme.cardTitle),
                if (note != null) DesignCopy(note!, size: 13),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
