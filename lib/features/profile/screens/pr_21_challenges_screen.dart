import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import 'package:go_router/go_router.dart';
import '../profile_widgets.dart';

class Pr21ChallengesScreen extends StatelessWidget {
  const Pr21ChallengesScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Challenges and streaks",
    body: ScreenColumn(
      children: [
        const DesignHeading('Challenges'),
        const ScreenColumn(
          gap: 8,
          children: [
            _Challenge('Say hi first, 3 times', 2),
            _Challenge('Finish coaching week 2', 1),
          ],
        ),
        const DesignCopy('Reward: 1 free boost · ends Sunday', size: 13),
      ],
    ),
    footer: AppButton(
      'Friends in common',
      onPressed: () => context.push('/settings/st-17'),
    ),
  );
}

class _Challenge extends StatelessWidget {
  const _Challenge(this.title, this.progress);
  final String title;
  final int progress;

  @override
  Widget build(BuildContext context) => DesignPanel(
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 72),
      child: ScreenColumn(
        gap: 10,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
              height: 1.25,
            ),
          ),
          DesignProgress(
            '',
            '$progress of 3',
            progress / 3,
            labelHeight: 1.2,
            solidBar: true,
          ),
        ],
      ),
    ),
  );
}
