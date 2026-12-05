import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/demo_data.dart';
import '../../../data/repositories/mock_repository.dart';

class On09ZonesScreen extends ConsumerStatefulWidget {
  const On09ZonesScreen({super.key});

  @override
  ConsumerState<On09ZonesScreen> createState() => _On09ZonesScreenState();
}

class _On09ZonesScreenState extends ConsumerState<On09ZonesScreen> {
  late final Set<String> _zones;
  bool _invalid = false;

  @override
  void initState() {
    super.initState();
    final saved = ref.read(onboardingProvider)['zones'];
    _zones = saved == null
        ? {'Dating', 'Serious & Marriage'}
        : saved
              .split('|')
              .map((zone) => zone == 'Marriage' ? 'Serious & Marriage' : zone)
              .toSet();
  }

  void _continue() {
    if (_zones.isEmpty) {
      setState(() => _invalid = true);
      return;
    }
    ref.read(onboardingProvider.notifier).save({'zones': _zones.join('|')});
    context.push('/onboarding/on-20');
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    footerBottom: 16,
    title: 'Choose zones',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('What are you looking for?'),
        const DesignCopy('Pick one or more. Each zone gets its own card.'),
        Column(
          spacing: 10,
          children: [
            for (final (title, detail, icon) in onboardingZones)
              Semantics(
                toggled: _zones.contains(title),
                child: Material(
                  color: AppColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: AppColors.outline),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => setState(() {
                      if (!_zones.remove(title)) _zones.add(title);
                      _invalid = false;
                    }),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      child: Row(
                        spacing: 12,
                        children: [
                          DesignIcon(icon, 22),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                DesignCopy(detail, size: 13),
                              ],
                            ),
                          ),
                          _ZoneSwitch(enabled: _zones.contains(title)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (_invalid)
          Text(
            'Pick at least one zone.',
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
      ],
    ),
    footer: AppButton('House rules', onPressed: _continue),
  );
}

class _ZoneSwitch extends StatelessWidget {
  const _ZoneSwitch({required this.enabled});
  final bool enabled;

  @override
  Widget build(BuildContext context) => Container(
    width: 44,
    height: 26,
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(13),
      color: enabled ? null : AppColors.deepPurple,
      gradient: enabled ? AppColors.actionGradient : null,
    ),
    child: AnimatedAlign(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 170),
      alignment: enabled ? Alignment.centerRight : Alignment.centerLeft,
      child: const CircleAvatar(radius: 10, backgroundColor: AppColors.text),
    ),
  );
}
