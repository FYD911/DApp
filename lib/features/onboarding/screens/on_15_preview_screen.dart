import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On15PreviewScreen extends ConsumerStatefulWidget {
  const On15PreviewScreen({super.key});

  @override
  ConsumerState<On15PreviewScreen> createState() => _On15PreviewScreenState();
}

class _On15PreviewScreenState extends ConsumerState<On15PreviewScreen> {
  String? _selected;

  String _displayZone(String zone) =>
      zone == 'Serious & Marriage' ? 'Marriage' : zone;

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(onboardingProvider);
    final profile = ref.watch(mockRepositoryProvider).profiles.first;
    final zones = session['zones']
        ?.split('|')
        .where((zone) => zone.isNotEmpty)
        .toList();
    final available = zones == null || zones.isEmpty
        ? ['Dating', 'Serious & Marriage']
        : zones;
    final active = available.contains(_selected) ? _selected! : available.first;
    final city = session['city'];
    final location = city == null || city == 'Melbourne' ? 'Fitzroy' : city;
    return OnboardingScaffold(
      title: 'Preview and publish',
      footerBottom: 16,
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Preview your cards'),
          const DesignCopy('Each zone card is published on its own.'),
          Container(
            height: 420,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomRight,
                colors: [AppColors.rich, AppColors.deepPurple],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: LayoutBuilder(
              builder: (_, constraints) => Stack(
                fit: StackFit.expand,
                children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Opacity(
                      opacity: .55,
                      child: DesignIcon(
                        'photo-avatar',
                        constraints.maxWidth * .84,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '${profile.name}, ${profile.age}',
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '$location · ${_displayZone(active)} card',
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final zone in available)
                ChoiceChip(
                  label: Text(_displayZone(zone)),
                  showCheckmark: false,
                  selected: zone == active,
                  selectedColor: AppColors.hot,
                  shape: const StadiumBorder(),
                  labelStyle: const TextStyle(
                    color: AppColors.text,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  backgroundColor: AppColors.surface,
                  side: BorderSide(
                    color: zone == active ? AppColors.hot : AppColors.outline,
                  ),
                  onSelected: (_) => setState(() => _selected = zone),
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Done',
        onPressed: () {
          ref.read(onboardingProvider.notifier).save({
            'published': 'yes',
            'publishedZones': available.join('|'),
          });
          context.push('/onboarding/complete');
        },
      ),
    );
  }
}
