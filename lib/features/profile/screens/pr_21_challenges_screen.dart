import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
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
      onPressed: () => showChatNotice(
        context,
        'Friends in common',
        'Mia and Liam are friends in common in the demo.',
      ),
    ),
  );
}

class _Challenge extends StatelessWidget {
  const _Challenge(this.title, this.progress);
  final String title;
  final int progress;

  @override
  Widget build(BuildContext context) => DesignPanel(
    child: ScreenColumn(
      gap: 10,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0),
        ),
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress / 3,
                  minHeight: 8,
                  color: AppColors.hot,
                  backgroundColor: AppColors.surfaceStrong,
                ),
              ),
            ),
            Text(
              '$progress of 3',
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.hot,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
