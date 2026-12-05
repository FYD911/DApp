import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On01WelcomeScreen extends ConsumerStatefulWidget {
  const On01WelcomeScreen({super.key});

  @override
  ConsumerState<On01WelcomeScreen> createState() => _On01WelcomeScreenState();
}

class _On01WelcomeScreenState extends ConsumerState<On01WelcomeScreen> {
  late final _city = TextEditingController(
    text: ref.read(onboardingProvider)['city'],
  );

  @override
  void dispose() {
    _city.dispose();
    super.dispose();
  }

  void _continue(String route) {
    final city = _city.text.trim();
    ref.read(onboardingProvider.notifier).save({
      'city': city.isEmpty ? 'Melbourne' : city,
    });
    context.push('/onboarding/$route');
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    hasHeroIcon: true,
    leading: const Center(child: DesignIcon('heart-mark', 26)),
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 8),
          child: Column(
            spacing: 10,
            children: [
              DesignIcon('heart-mark', 76),
              DesignHeading('Dating to Marry', size: 30),
              DesignCopy(
                'Tell us who you are once, by voice. We find your people.',
                align: TextAlign.center,
              ),
            ],
          ),
        ),
        const Column(
          spacing: 10,
          children: [
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: _ZoneTile(
                    'dating',
                    'Dating',
                    'Meet someone new',
                    strong: true,
                  ),
                ),
                Expanded(
                  child: _ZoneTile(
                    'marriage',
                    'Marriage',
                    'Serious, with family',
                  ),
                ),
              ],
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: _ZoneTile(
                    'friendship',
                    'Friendship',
                    'Your new circle',
                  ),
                ),
                Expanded(
                  child: _ZoneTile(
                    'communities',
                    'Communities',
                    'Groups and events',
                    strong: true,
                  ),
                ),
              ],
            ),
          ],
        ),
        DesignField(label: 'Your city', hint: 'Melbourne', controller: _city),
      ],
    ),
    footer: Column(
      spacing: 6,
      children: [
        AppButton('Get started', onPressed: () => _continue('on-04')),
        AppButton(
          'Join the waitlist',
          primary: false,
          outlined: true,
          onPressed: () => _continue('on-02'),
        ),
        AppButton(
          'I have an invite',
          primary: false,
          onPressed: () => _continue('on-03'),
        ),
        AppButton(
          'I already have an account',
          primary: false,
          onPressed: () => _continue('on-06'),
        ),
      ],
    ),
  );
}

class _ZoneTile extends StatelessWidget {
  const _ZoneTile(this.icon, this.title, this.caption, {this.strong = false});
  final String icon;
  final String title;
  final String caption;
  final bool strong;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: strong ? AppColors.surfaceStrong : AppColors.surface,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      spacing: 6,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DesignIcon(icon, 22),
        Text(
          title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        DesignCopy(caption, size: 12.5),
      ],
    ),
  );
}
